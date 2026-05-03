# variable "region" {
#     type = string
#     # default = "ap-south-1"
#     description = "AWS region"
# }

# variable "project_name" {
#     type = string
#     # default = "shopsphere"
#     description = "Project name"
# }

# variable "environment" {
#     type = string
#     default = "dev"
#     description = "Environment (dev/prod)"
# }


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