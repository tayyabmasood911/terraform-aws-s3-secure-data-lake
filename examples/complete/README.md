# Complete Example — S3 Secure Data Lake

This example provisions a customer-managed KMS key with rotation enabled and wires it into the root `terraform-aws-s3-secure-data-lake` module.

## Usage

```bash
terraform init
terraform plan
terraform apply
```

> **Note:** S3 bucket policies in this module enforce `aws:kms` server-side encryption on `s3:PutObject` and TLS 1.2+ transport security. Ensure clients send compatible encryption headers and TLS versions.
