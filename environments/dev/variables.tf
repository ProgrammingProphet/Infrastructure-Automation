# variable "aws_region" {}
# variable "project_name" {}
# variable "environment" {}


variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment (dev/prod)"
  type        = string
}

variable "allowed_ssh_cidr_blocks" {
  description = "List of IP addresses allowed to SSH into the EC2 instance"
  # type        = list(string)
  type = list(string)
}

