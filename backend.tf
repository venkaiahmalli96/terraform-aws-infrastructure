terraform {
  backend "s3" {
    bucket         = "venkaiah-terraform-state-2026"
    key            = "terraform-aws-infrastructure/terraform.tfstate"
    region         = "eu-west-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}

