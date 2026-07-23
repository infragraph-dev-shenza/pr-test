variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Name of the S3 bucket (must be globally unique)"
  type        = string
  default     = "infragraph-test-bucket-${random_id.suffix.hex}"
}

variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "dev"
}
