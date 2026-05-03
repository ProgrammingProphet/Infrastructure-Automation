variable "vpc_id" {
  type = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "allowed_http_cidr_blocks" {
  description = "Allowed CIDR for HTTP"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "allowed_ssh_cidr_blocks" {
  description = "Allowed CIDR for SSH"
  type        = list(string)
  default     = ["43.243.213.183/32"]
}

# Security Group variables for ALB
variable "source_security_group_ids" {
  description = "Allow traffic from these SGs"
  type        = list(string)
}

variable "name_suffix" {
  description = "Suffix to differentiate SGs"
  type        = string
}