terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Optional but strongly recommended: store Terraform state in an existing S3 bucket
  # so GitHub Actions does not lose track of the bucket on subsequent runs.
  # backend "s3" {
  #   bucket = "your-existing-terraform-state-bucket"
  #   key    = "git-demo/s3/terraform.tfstate"
  #   region = "ap-southeast-2"
  # }
}

provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_s3_bucket" "demo_bucket" {
  bucket = "karthikashokan-git-demo-bucket-2026" # Must be globally unique

  tags = {
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

resource "aws_s3_bucket_public_access_block" "demo_bucket_pab" {
  bucket = aws_s3_bucket.demo_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
