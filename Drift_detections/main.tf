provider "aws" {
  region = "ap-south-1"
}

locals {
  is_drifted = trimspace(var.current_ami_id) != trimspace(var.approved_ami_id)

  drift_message = (
    local.is_drifted
    ? "Drift detected: the instance is running an outdated image and needs to be rebuilt.."
    : "No drift: the server is running the latest approved image."
  )
}