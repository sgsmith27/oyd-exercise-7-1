variable "queue_name" {
  description = "Name of the main SQS queue"
  type        = string
}

variable "max_receive_count" {
  description = "Maximum number of receives before moving message to the DLQ"
  type        = number
}

variable "message_retention_seconds" {
  description = "Seconds a message is retained in the dead-letter queue"
  type        = number
}

variable "visibility_timeout_seconds" {
  description = "Visibility timeout for the main SQS queue in seconds"
  type        = number
}