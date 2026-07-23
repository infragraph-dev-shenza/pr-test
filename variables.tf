variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "instance_name" {
  description = "Name tag for the instance"
  type        = string
  default     = "terraform-ec2-example"
}

variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "dev"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance (hardcoded to avoid ec2:DescribeImages)"
  type        = string
  default     = "ami-0c02fb55956c7d316" # Amazon Linux 2023, us-east-1
}
