output "instance_id" {
  description = "The unique EC2 instance ID assigned by AWS."
  value       = aws_instance.this.id
}

output "private_ip" {
  description = "The private IPv4 address assigned to the EC2 instance."
  value       = aws_instance.this.private_ip
}