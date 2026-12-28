## Install

```hcl
Terraform provider declaration (no shell install command):

```hcl
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}
```
```

# Amazon S3 with Terraform

The `hashicorp/aws` Terraform provider manages Amazon S3 resources. This guide covers the listed resources: `aws_s3_bucket`, `aws_s3_object`, and `aws_s3_bucket_versioning`.

## Provider declaration

Terraform providers do not use a shell install command. Declare the provider in `required_providers`; Terraform downloads it during initialization.

```hcl
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
```

## Create a bucket and enable versioning

Use `aws_s3_bucket` to create the bucket. Configure `aws_s3_bucket_versioning` separately for that bucket by referencing its `id`.

```hcl
resource "aws_s3_bucket" "example" {
  bucket = "my-example-bucket"
}

resource "aws_s3_bucket_versioning" "example" {
  bucket = aws_s3_bucket.example.id

  versioning_configuration {
    status = "Enabled"
  }
}
```

Bucket names must satisfy Amazon S3 naming requirements and be unique as required by S3.

## Upload an object

Use `aws_s3_object` to upload content to the bucket. Its `bucket` argument references the bucket created by `aws_s3_bucket`.

```hcl
resource "aws_s3_object" "example" {
  bucket  = aws_s3_bucket.example.id
  key     = "example.txt"
  content = "Hello from Terraform"
}
```

Terraform infers the dependency on the bucket from the reference. The bucket, its versioning configuration, and the object can therefore be managed together; versioning applies to object changes made after it is enabled.