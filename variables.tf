variable "queue_name" {
  description = "Name of SQS queue"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}

variable "fifo_queue" {
  description = "FIFO queue"
  type        = bool
  default     = false
}

variable "content_based_deduplication" {
  description = "Content based deduplication"
  type        = bool
  default     = false
}

variable "visibility_timeout_seconds" {
  description = "Visibility timeout"
  type        = number
  default     = 30
}

variable "message_retention_seconds" {
  description = "Message retention period"
  type        = number
  default     = 345600
}

variable "max_message_size" {
  description = "Max message size in bytes"
  type        = number
  default     = 262144
}

variable "delay_seconds" {
  description = "Delay seconds"
  type        = number
  default     = 0
}

variable "receive_wait_time_seconds" {
  description = "Long polling wait time"
  type        = number
  default     = 0
}

variable "kms_master_key_id" {
  description = "KMS key ID"
  type        = string
  default     = null
}

variable "kms_data_key_reuse_period_seconds" {
  description = "KMS data key reuse period"
  type        = number
  default     = 300
}

variable "create_dlq" {
  description = "Create dead letter queue"
  type        = bool
  default     = false
}

variable "max_receive_count" {
  description = "Max receive count for DLQ"
  type        = number
  default     = 5
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}
