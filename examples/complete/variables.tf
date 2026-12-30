variable "aws_region" {
  type        = string
  description = "AWS region to deploy the example data lake"
  default     = "us-east-1"
}

variable "environment" {
  type        = string
  description = "Deployment environment label"
  default     = "production"
}

variable "bucket_prefix" {
  type        = string
  description = "Prefix for the S3 data lake bucket name"
  default     = "example-secure-lake-"
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to all created resources"
  default = {
    Project = "s3-secure-data-lake-example"
    Owner   = "platform-team"
  }
}
