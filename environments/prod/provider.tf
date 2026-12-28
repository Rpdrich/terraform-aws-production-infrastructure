provider "aws" {
  region  = "ap-south-1"
  profile = "iam-lab"

  default_tags {
    tags = {
      Project     = "Terraform-Production-Infrastructure"
      Environment = "prod"
      ManagedBy   = "Terraform"
    }
  }
}
