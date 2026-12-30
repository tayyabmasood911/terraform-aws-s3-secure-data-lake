terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_kms_key" "data_lake" {
  description             = "CMK for encrypting S3 secure data lake objects"
  deletion_window_in_days = 30
  enable_key_rotation     = true
  tags                    = var.tags
}

module "s3_data_lake" {
  source = "../../"

  aws_region                   = var.aws_region
  environment                  = var.environment
  bucket_prefix                = var.bucket_prefix
  force_destroy                = false
  enable_versioning            = true
  kms_key_arn                  = aws_kms_key.data_lake.arn
  transition_days_ia           = 30
  transition_days_glacier      = 90
  transition_days_deep_archive = 180
  expiration_days_noncurrent   = 365
  tags                         = var.tags
}
