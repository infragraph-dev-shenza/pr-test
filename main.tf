# Copyright IBM Corp. 2024, 2026

terraform {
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

resource "aws_instance" "example" {
  # Amazon Linux 2023 AMI (us-east-1) — hardcoded to avoid ec2:DescribeImages
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name        = var.instance_name
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

output "instance_id" {
  value = aws_instance.example.id
}

output "public_ip" {
  value = aws_instance.example.public_ip
}
