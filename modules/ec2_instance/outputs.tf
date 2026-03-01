# ==============================================================================
# EC2 Instance Module Outputs
# ==============================================================================
# Outputs for the EC2 instance resource

# ------------------------------------------------------------------------------
# Instance Identifiers
# ------------------------------------------------------------------------------
output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.this.id
}

output "arn" {
  description = "ARN of the EC2 instance"
  value       = aws_instance.this.arn
}

# ------------------------------------------------------------------------------
# Network Information
# ------------------------------------------------------------------------------
output "private_ip" {
  description = "Private IP address of the instance"
  value       = aws_instance.this.private_ip
}

output "public_ip" {
  description = "Public IP address of the instance (if assigned)"
  value       = aws_instance.this.public_ip
}

output "availability_zone" {
  description = "AZ where the instance is launched"
  value       = aws_instance.this.availability_zone
}
