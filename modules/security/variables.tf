variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "allowed_ssh_cidr" {
  description = "Trusted public IP address in CIDR notation"
  type        = string
  default     = ""
}
