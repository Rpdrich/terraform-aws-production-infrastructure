variable "project_name" {
  type    = string
  default = "Cloud-Infrastructure"
}

variable "environment" {
  type    = string
  default = "prod"
}

variable "availability_zone" {
  type    = string
  default = "ap-south-1c"
}

variable "vpc_cidr" {
  type    = string
  default = "10.30.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.30.1.0/24"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.30.2.0/24"
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
  default     = "ami-0960c2f9139091f16"
}

variable "instance_type" {
  type    = string
  default = "t3.small"
}
