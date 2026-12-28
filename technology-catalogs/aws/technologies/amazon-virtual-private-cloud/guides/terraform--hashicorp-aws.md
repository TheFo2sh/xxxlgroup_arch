## Install

```hcl
# Terraform providers are declared in configuration; use the required_providers block shown in the guide.
```

# Amazon VPC with Terraform

The `hashicorp/aws` Terraform provider manages Amazon VPC resources. This guide covers only the listed resources: `aws_vpc`, `aws_subnet`, `aws_route`, `aws_internet_gateway`, `aws_nat_gateway`, `aws_network_interface`, `aws_route_table`, `aws_security_group`, and `aws_vpc_endpoint`.

## Declare the provider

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

## Create a VPC and subnet

```hcl
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
}
```

The `aws_subnet` resource is associated with the `aws_vpc` through `vpc_id`.

## Add an internet gateway, route table, and route

```hcl
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
}

resource "aws_route" "internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}
```

The `aws_route` resource adds a route to the `aws_route_table`, using the `aws_internet_gateway` as its gateway. A subnet can then be associated with the route table when configuring the relevant route-table association supported by the provider.

## Add a NAT gateway

```hcl
resource "aws_nat_gateway" "private" {
  subnet_id = aws_subnet.public.id
}
```

The `aws_nat_gateway` is placed in the public `aws_subnet`. It can be used as a target for routes from private network areas when the corresponding route configuration is added.

## Configure a security group

```hcl
resource "aws_security_group" "web" {
  name   = "web"
  vpc_id = aws_vpc.main.id

  ingress {
    protocol    = "tcp"
    from_port   = 443
    to_port     = 443
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}
```

The `aws_security_group` belongs to the `aws_vpc` and defines network traffic rules.

## Create a network interface

```hcl
resource "aws_network_interface" "app" {
  subnet_id       = aws_subnet.public.id
  security_groups = [aws_security_group.web.id]
}
```

The `aws_network_interface` is placed in the `aws_subnet` and uses the `aws_security_group` for traffic control.

## Create a VPC endpoint

```hcl
resource "aws_vpc_endpoint" "service" {
  vpc_id            = aws_vpc.main.id
  service_name      = "com.amazonaws.us-east-1.example"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_route_table.public.id]
}
```

The `aws_vpc_endpoint` belongs to the `aws_vpc` and, in this example, is associated with the `aws_route_table`. Replace the `service_name` value with the service endpoint required by your environment.

Together, these resources define the VPC, divide it into subnets, provide gateway and route-table connectivity, apply security-group rules to network interfaces, and expose a service through a VPC endpoint.