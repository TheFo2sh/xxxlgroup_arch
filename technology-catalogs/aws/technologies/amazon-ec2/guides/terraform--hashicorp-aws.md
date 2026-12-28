## Install

```hcl
Terraform provider declaration: add `hashicorp/aws` under `terraform.required_providers` with source `hashicorp/aws`, then run `terraform init`.
```

# Amazon EC2 with Terraform

The `hashicorp/aws` Terraform provider manages the specified Amazon EC2 resources. Declare the provider in `required_providers`, configure it with the target AWS region, and then use the EC2 resources.

## Provider declaration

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

## EC2 fleet

Use `aws_ec2_fleet` to define an EC2 fleet. Its configuration can describe the fleet's launch and capacity settings according to the resource schema supported by the provider.

```hcl
resource "aws_ec2_fleet" "example" {
  # Add the fleet's supported launch and capacity configuration here.
}
```

## Dedicated EC2 host

Use `aws_ec2_host` to declare a dedicated EC2 host.

```hcl
resource "aws_ec2_host" "example" {
  # Add the host's supported configuration here.
}
```

## EC2 instance state

Use `aws_ec2_instance_state` to manage the state of an existing EC2 instance. Reference the instance identifier when configuring the resource.

```hcl
variable "instance_id" {
  type = string
}

resource "aws_ec2_instance_state" "example" {
  instance_id = var.instance_id
  state       = "running"
}
```

These resources address different EC2 concerns: `aws_ec2_fleet` manages a fleet, `aws_ec2_host` manages a dedicated host, and `aws_ec2_instance_state` manages the state of an instance. They can be declared in the same configuration when those EC2 components are part of the same deployment, but the instance-state resource requires an existing instance identifier.

Run Terraform initialization after adding the configuration:

```shell
terraform init
```

Then review and apply the configuration:

```shell
terraform plan
terraform apply
```