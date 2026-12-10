variable "name" {
  description = "Name identifier for the EC2 instance, used in resource naming and the Name tag."
  type        = string

  validation {
    condition     = length(trimspace(var.name)) > 0
    error_message = "The instance name must not be empty."
  }
}

variable "ami_id" {
  description = "The approved Amazon Machine Image (AMI) ID to launch the instance with."
  type        = string

  validation {
    condition     = can(regex("^ami-[a-z0-9]{8,17}$", var.ami_id))
    error_message = "The ami_id must be a valid AWS AMI format (e.g., ami-0123456789abcdef0)."
  }
}

variable "instance_type" {
  description = "EC2 instance type defining compute and memory capacity."
  type        = string
  default     = "t3.medium"
}

variable "environment" {
  description = "Deployment environment tag. Allowed values: dev, staging, prod."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Invalid environment '${var.environment}'. Allowed values are strictly: dev, staging, or prod."
  }
}

variable "subnet_id" {
  description = "Optional VPC Subnet ID to launch the instance into. Uses default VPC subnet if null."
  type        = string
  default     = null
}

variable "vpc_security_group_ids" {
  description = "Optional list of Security Group IDs to associate with the instance."
  type        = list(string)
  default     = null
}

variable "additional_tags" {
  description = "Optional map of additional custom tags to merge with standard platform tags."
  type        = map(string)
  default     = {}
}