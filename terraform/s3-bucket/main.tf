# Copyright IBM Corp. 2024, 2026

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.8.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
  required_version = "~> 1.7"
}

provider "aws" {
  region = var.aws_region
}

locals {
  bucket_name = "${var.bucket_name}-${random_id.suffix.hex}"
}
resource "random_id" "suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "infragraph_bucket" {
  bucket = local.bucket_name

  versioning {
    enabled = true
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = {
    Name        = var.bucket_name
    Environment = var.environment
    ManagedBy   = "terraform"
    Owner       = "infra-team"
  }
}

resource "aws_s3_bucket_public_access_block" "infragraph_bucket" {
  bucket = aws_s3_bucket.infragraph_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

output "bucket_arn" {
  value = aws_s3_bucket.infragraph_bucket.arn
}

output "bucket_name" {
  value = aws_s3_bucket.infragraph_bucket.id
}
