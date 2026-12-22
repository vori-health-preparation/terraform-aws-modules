###########################################################
# Connect Instance
###########################################################

output "aws_connect_instance_id" {
  description = "AWS Connect Customer Instance ID"
  value       = try(aws_connect_instance.this.id, null)
}

output "aws_connect_instance_arn" {
  description = "AWS Connect Customer Instance ARN"
  value       = try(aws_connect_instance.this.arn, null)
}

###########################################################
# User Management
###########################################################

output "aws_connect_instance_admin_user_id" {
  description = "Admin User ID"
  value       = try(aws_connect_user.admin[0].id, null)
}

output "aws_connect_instance_admin_user_arn" {
  description = "Admin User ID"
  value       = try(aws_connect_user.admin[0].arn, null)
}

output "aws_connect_instance_admin_user_details" {
  description = "Admin User Details"
  value = {
    name            = try(aws_connect_user.admin[0].name, null)
    first_name      = try(aws_connect_user.admin[0].identity_info[0].first_name, null)
    last_name       = try(aws_connect_user.admin[0].identity_info[0].last_name, null)
    email           = try(aws_connect_user.admin[0].identity_info[0].email, null)
    secondary_email = try(aws_connect_user.admin[0].identity_info[0].secondary_email, null)
  }
}
