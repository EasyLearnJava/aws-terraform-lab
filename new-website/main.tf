terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "website" {
  source = "./modules/s3_website"

  # must be globally unique across all AWS accounts
  bucket_name = "aws-terraform-lab-4431ap7o"
  index_file  = "${path.module}/index.html"
}

output "my_website_url" {
  value = module.website.website_url
}

output "s3_bucket_arn" {
  value = module.website.website_bucket_arn
}
