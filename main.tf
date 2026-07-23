# Copyright IBM Corp. 2024, 2026

terraform {
  cloud {
    organization = "YOUR_TFC_ORG"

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

resource "aws_security_group" "infragraph" {
  name        = "infragraph-${var.environment}-sg"
  description = "Infragraph test security group"

  tags = {
    Name        = "infragraph-${var.environment}-sg"
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

output "security_group_id" {
  value = aws_security_group.infragraph.id
}

output "security_group_arn" {
  value = aws_security_group.infragraph.arn
}
