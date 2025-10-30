locals {
  common_tags = merge(var.tags, {
    Environment = var.environment
    ManagedBy   = "Terraform"
    Module      = "tf-module-sqs"
  })
}

resource "aws_sqs_queue" "dlq" {
  count = var.create_dlq ? 1 : 0

  fifo_queue                  = var.fifo_queue
  kms_data_key_reuse_period_seconds = var.kms_data_key_reuse_period_seconds
  kms_master_key_id           = var.kms_master_key_id
  message_retention_seconds   = var.message_retention_seconds
  name                        = var.fifo_queue ? "${var.queue_name}-dlq.fifo" : "${var.queue_name}-dlq"

  tags = merge(local.common_tags, {
    Name = "${var.queue_name}-dlq"
  })
}

resource "aws_sqs_queue" "this" {
  content_based_deduplication  = var.content_based_deduplication
  delay_seconds                = var.delay_seconds
  fifo_queue                   = var.fifo_queue
  kms_data_key_reuse_period_seconds = var.kms_data_key_reuse_period_seconds
  kms_master_key_id            = var.kms_master_key_id
  max_message_size             = var.max_message_size
  message_retention_seconds    = var.message_retention_seconds
  name                         = var.queue_name
  receive_wait_time_seconds    = var.receive_wait_time_seconds
  visibility_timeout_seconds   = var.visibility_timeout_seconds

  dynamic "redrive_policy" {
    for_each = var.create_dlq ? [1] : []
    content {
      deadLetterTargetArn = aws_sqs_queue.dlq[0].arn
      maxReceiveCount     = var.max_receive_count
    }
  }

  tags = local.common_tags
}
