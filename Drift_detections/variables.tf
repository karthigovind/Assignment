variable "current_ami_id" {
  description = "The AMI ID currently used by the EC2 instance."
  type        = string

  validation {
    condition     = can(regex("^ami-[a-z0-9]{8,17}$", var.current_ami_id))
    error_message = "Invalid AMI ID. It must start with 'ami-' followed by letters and numbers (e.g., ami-0123456789abcdef0)."
  }
}

variable "approved_ami_id" {
  description = "The new AMI ID to use for the EC2 instance."
  type        = string

  validation {
    condition     = can(regex("^ami-[a-z0-9]{8,17}$", var.approved_ami_id))
    error_message = "Invalid approved AMI ID. It must start with 'ami-' followed by letters and numbers (e.g., ami-0987654321fedcba0)."
  }
}