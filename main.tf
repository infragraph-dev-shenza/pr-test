# Copyright IBM Corp. 2024, 2026

terraform {
  cloud {
    organization = "shenza1-test"

    workspaces {
      name = "pr-test"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.8"
    }
  }
  required_version = "~> 1.7"
}

provider "aws" {
  region = var.aws_region
}

resource "aws_cloudwatch_log_group" "infragraph" {
  name              = "/infragraph/${var.environment}"
  retention_in_days = 7

  tags = {
    Name        = "infragraph-${var.environment}-logs"
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

output "log_group_name" {
  value = aws_cloudwatch_log_group.infragraph.name
}

output "log_group_arn" {
  value = aws_cloudwatch_log_group.infragraph.arn
}
//abc