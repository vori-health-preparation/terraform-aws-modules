output "user_identifiers" {
  description = "User Identifiers"
  value = { for k, v in var.users_info : v.name => {
    arn     = aws_connect_user.this[v.name].arn
    id      = aws_connect_user.this[v.name].id
    user_id = aws_connect_user.this[v.name].user_id
  } }
}
