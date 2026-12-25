output "routing_profile_info" {
  description = "Routing Profile Identifiers"
  value = {
    arn                = aws_connect_routing_profile.this.arn
    id                 = aws_connect_routing_profile.this.id
    routing_profile_id = aws_connect_routing_profile.this.routing_profile_id
  }
}
