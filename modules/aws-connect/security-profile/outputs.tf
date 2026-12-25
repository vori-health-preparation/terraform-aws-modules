output "security_profile_full_id" {
  description = "ID of hosting AWS Connect Instance and Security Profile ID seperated by `:`"
  value       = aws_connect_security_profile.this.id
}

output "security_profile_id" {
  description = "Security Profile ID (same as the right side of `:` of full id)"
  value       = aws_connect_security_profile.this.security_profile_id
}

output "security_profile_arn" {
  description = "Security Profile ARN"
  value       = aws_connect_security_profile.this.arn
}
