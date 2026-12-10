provider "aws" {
    region = "ap-south-1a"
}

locals {
  standard_tags = {
    Name        = "${var.environment}-${var.name}"
    Environment = var.environment
    ManagedBy   = "Terraform"
    PatchCycle  = "30-Day-Immutable"
  }

  merged_tags = merge(var.additional_tags, local.standard_tags)
}

resource "aws_instance" "my_ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids

  tags = local.merged_tags

  lifecycle {
    create_before_destroy = true
  }
}