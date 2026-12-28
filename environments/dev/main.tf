module "networking" {
  source = "../../modules/networking"

  project_name      = var.project_name
  environment       = var.environment
  availability_zone = var.availability_zone
}

module "security" {
  source = "../../modules/security"

  project_name     = var.project_name
  environment      = var.environment
  vpc_id           = module.networking.vpc_id
  allowed_ssh_cidr = ""
}

module "ec2" {
  source = "../../modules/ec2"

  project_name      = var.project_name
  environment       = var.environment
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  subnet_id         = module.networking.public_subnet_id
  security_group_id = module.security.security_group_id
  root_volume_size  = 8
}
