variable "project_name" {
  type    = string
  default = "Cloud-Infrastructure"
}

variable "environment" {
  type    = string
  default = "qa"
}

variable "availability_zone" {
  type    = string
  default = "ap-south-1b"
}

variable "vpc_cidr" {
  type    = string
  default = "10.20.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.20.1.0/24"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.20.2.0/24"
}

variable "ami_id" {
  type    = string
  default = "ami-0960c2f9139091f16"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}
