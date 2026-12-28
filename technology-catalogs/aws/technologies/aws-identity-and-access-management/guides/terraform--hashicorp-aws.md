## Install

```hcl
# Terraform providers are installed by Terraform from the required_providers declaration; no shell install command applies.
```

# AWS IAM with Terraform

Use the `hashicorp/aws` provider to manage the listed AWS Identity and Access Management resources: `aws_iam_group`, `aws_iam_policy`, `aws_iam_role`, `aws_iam_user`, and `aws_iam_instance_profile`.

## Provider declaration

Declare the provider in `required_providers` and configure it with the AWS region:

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

## Users, groups, and policies

An `aws_iam_user` creates an IAM user. An `aws_iam_group` creates a group, and an `aws_iam_policy` defines a reusable policy that can be associated with IAM identities through the provider's supported IAM configuration.

```hcl
resource "aws_iam_user" "app" {
  name = "app-user"
}

resource "aws_iam_group" "app" {
  name = "app-group"
}

resource "aws_iam_policy" "read_only" {
  name        = "app-read-only"
  description = "Read-only permissions for the application"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["s3:GetObject"]
      Resource = "*"
    }]
  })
}
```

## Roles and instance profiles

An `aws_iam_role` creates an IAM role. An `aws_iam_instance_profile` packages a role for use by an EC2 instance. The instance profile references the role through its `role` argument.

```hcl
resource "aws_iam_role" "app" {
  name = "app-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRole"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_instance_profile" "app" {
  name = "app-instance-profile"
  role = aws_iam_role.app.name
}
```

The examples show how the listed resources can be combined: users and groups represent IAM identities, policies define permissions, roles provide assumable identities, and an instance profile makes a role available to an EC2 instance. Add the required policy and identity associations according to the permissions model for your deployment.