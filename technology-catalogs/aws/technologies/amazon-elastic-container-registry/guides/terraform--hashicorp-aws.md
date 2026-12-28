# Amazon ECR with Terraform

The `hashicorp/aws` Terraform provider manages Amazon Elastic Container Registry (ECR) resources. This package group covers `aws_ecr_repository`, which declares an ECR repository.

## Provider declaration

Declare the provider in `required_providers` and configure it with the AWS provider settings required by your environment:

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

## Create an ECR repository

Use `aws_ecr_repository` to create a repository for container images:

```hcl
resource "aws_ecr_repository" "app" {
  name = "example-app"
}
```

The repository can then be referenced by other Terraform configuration through its attributes, such as its repository URL:

```hcl
output "repository_url" {
  value = aws_ecr_repository.app.repository_url
}
```

Apply the configuration with Terraform after initializing the provider:

```shell
terraform init
terraform apply
```

This guide covers the `aws_ecr_repository` resource provided by `hashicorp/aws` and does not include other resources from the provider.