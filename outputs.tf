output "queue_url" {
  description = "URL of the queue"
  value       = aws_sqs_queue.this.url
}

output "queue_arn" {
  description = "ARN of the queue"
  value       = aws_sqs_queue.this.arn
}

output "dlq_arn" {
  description = "ARN of the DLQ"
  value       = var.create_dlq ? aws_sqs_queue.dlq[0].arn : null
}
