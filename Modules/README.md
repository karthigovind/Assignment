# AWS EC2 Terraform Setup

Provisions an AWS EC2 instance in `ap-south-1` (Mumbai) with enforced standard tags, input validation, and zero-downtime replacement (`create_before_destroy`).

## Files
- **`main.tf`** – Configures the AWS provider, merges standard + custom tags, and defines the EC2 instance.
- **`variables.tf`** – Defines required/optional inputs and validation rules.
- **`outputs.tf`** – Outputs the created `instance_id` and `private_ip`.

## Inputs

| Variable | Required | Default | Description |
| :--- | :---: | :--- | :--- |
| `name` | Yes | — | Server name (cannot be empty). |
| `ami_id` | Yes | — | Valid AWS AMI ID (`ami-...`). |
| `environment` | Yes | — | Must be `dev`, `staging`, or `prod`. |
| `instance_type` | No | `t3.medium` | EC2 instance size. |
| `subnet_id` | No | `null` | VPC Subnet ID (uses default VPC if omitted). |
| `vpc_security_group_ids` | No | `null` | List of Security Group IDs. |
| `additional_tags` | No | `{}` | Extra custom tags (standard tags take priority). |

## Outputs
- **`instance_id`** – AWS EC2 Instance ID.
- **`private_ip`** – Private IPv4 address.

## Quick Start

```bash
terraform init
terraform fmt
terraform validate
terraform plan -out=tfplan
terraform apply "tfplan"