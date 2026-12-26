output "user_identifiers" {
  description = "User Identifiers"
  value = { for k, v in var.users_info : k.name => {
    arn     = aws_connect_user.this[k.name].arn
    id      = aws_connect_user.this[k.name].id
    user_id = aws_connect_user.this[k.name].user_id
  } }
}
