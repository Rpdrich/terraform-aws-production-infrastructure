output "vpc_id" {
  value = module.networking.vpc_id
}

output "public_subnet_id" {
  value = module.networking.public_subnet_id
}

output "private_subnet_id" {
  value = module.networking.private_subnet_id

}

output "vpc_cidr" {
  value = module.networking.vpc_cidr
}

output "security_group_id" {
  description = "Dev web security group ID"
  value       = module.security.security_group_id
}

output "security_group_name" {
  description = "Dev web security group name"
  value       = module.security.security_group_name
}

output "instance_id" {
  description = "Dev EC2 instance ID"
  value       = module.ec2.instance_id
}

output "public_ip" {
  description = "Dev EC2 public IP"
  value       = module.ec2.public_ip
}

output "public_dns" {
  description = "Dev EC2 public DNS"
  value       = module.ec2.public_dns
}

output "availability_zone" {
  description = "EC2 availability zone"
  value       = module.ec2.availability_zone
}
