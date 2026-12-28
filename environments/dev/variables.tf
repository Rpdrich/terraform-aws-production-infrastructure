variable "project_name" {
  type    = string
  default = "Cloud-Infrastructure"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "availability_zone" {
  type    = string
  default = "ap-south-1a"
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
  default     = "ami-0960c2f9139091f16"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
