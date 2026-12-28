## Install

```hcl
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
```

# CloudWatch Application Insights with Terraform

The `hashicorp/aws` Terraform provider manages CloudWatch Application Insights applications through the `aws_applicationinsights_application` resource. This guide covers that resource only.

## Provider declaration

Declare the provider in `required_providers` and configure it with the AWS settings required by your environment:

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

## Create an Application Insights application

Use `aws_applicationinsights_application` to declare an application to be monitored for operational issues:

```hcl
resource "aws_applicationinsights_application" "example" {
  resource_group_name = "example-application"
}
```

The `aws_applicationinsights_application` resource represents the CloudWatch Application Insights application. Configure its supported resource attributes as required for the application you want to monitor. Multiple application resources can be declared independently by using distinct Terraform resource names.

After adding the configuration, use the normal Terraform workflow:

```sh
terraform init
terraform plan
terraform apply
```

`terraform init` installs the `hashicorp/aws` provider, while `terraform plan` previews and `terraform apply` creates or updates the declared `aws_applicationinsights_application` resources.