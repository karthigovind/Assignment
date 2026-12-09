output "drift_detected" {
  description = "True if the instance is using an outdated AMI, false if it matches the approved AMI."
  value       = local.is_drifted
}

output "drift_status" {
  description = "Status message showing whether the instance is using the approved AMI."
  value       = local.drift_message
}