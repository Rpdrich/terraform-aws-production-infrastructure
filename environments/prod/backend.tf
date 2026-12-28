terraform {
  backend "s3" {
    bucket       = "terraform-prod-infra-state-483882440701"
    key          = "terraform-aws-production-infrastructure/prod/terraform.tfstate"
    region       = "ap-south-1"
    profile      = "iam-lab"
    use_lockfile = true
  }
}
