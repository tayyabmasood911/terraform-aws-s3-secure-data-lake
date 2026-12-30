output "bucket_id" {
  description = "ID of the created S3 data lake bucket"
  value       = module.s3_data_lake.bucket_id
}

output "bucket_arn" {
  description = "ARN of the created S3 data lake bucket"
  value       = module.s3_data_lake.bucket_arn
}

output "kms_key_arn" {
  description = "ARN of the customer-managed KMS key"
  value       = aws_kms_key.data_lake.arn
}
