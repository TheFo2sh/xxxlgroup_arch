## Install

```hcl
terraform {\n  required_providers {\n    aws = {\n      source = "hashicorp/aws"\n    }\n  }\n}
```

# AWS Outposts with Terraform

The `hashicorp/aws` Terraform provider manages AWS Outposts resources. This guide covers the `aws_outposts_capacity_task` resource, which represents an Outposts capacity task.

## Provider declaration

Declare the `hashicorp/aws` provider in `required_providers`:

```hcl
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}
```

Configure the provider for the AWS account and region where the Outposts capacity task is managed. The example region is illustrative; use the region appropriate for your Outposts deployment.

## Configure an Outposts capacity task

Declare an `aws_outposts_capacity_task` resource and provide its required configuration according to the provider schema and the capacity you want AWS Outposts to process:

```hcl
resource "aws_outposts_capacity_task" "example" {
  # Add the capacity-task arguments required by the provider schema.
  # For example, identify the Outpost and requested capacity.
}
```

After adding the resource configuration, run Terraform's normal workflow:

```sh
terraform init
terraform plan
terraform apply
```

Terraform will create and manage the Outposts capacity task represented by `aws_outposts_capacity_task.example`. Use additional `aws_outposts_capacity_task` resources when you need to manage separate capacity tasks; each resource should describe one task independently.