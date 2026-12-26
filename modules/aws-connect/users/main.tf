data "aws_connect_instance" "this" {
  instance_id = var.aws_instance_id
}

data "aws_connect_routing_profile" "this" {
  for_each    = { for k, v in var.users_info : v.name => v.routing_profile_name if v.routing_profile_name != null && v.routing_profile_name != "" }
  instance_id = var.aws_instance_id
  name        = each.value
}

data "aws_connect_security_profile" "this" {
  for_each    = { for k, v in var.users_info : v.name => v.security_profile_name if v.security_profile_name != null && v.security_profile_name != "" }
  instance_id = var.aws_instance_id
  name        = each.value
}

locals {
  identity_management_type = data.aws_connect_instance.this.identity_management_type
  users                    = { for u in var.users_info : u.name => u }
}

resource "random_password" "this" {
  for_each         = local.identity_management_type == "CONNECT_MANAGED" ? local.users : {}
  length           = 24
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
  min_lower        = 2
  min_upper        = 2
  min_numeric      = 2
  min_special      = 2
}

resource "aws_connect_user" "this" {
  for_each          = local.users
  instance_id       = var.aws_instance_id
  name              = each.value.name
  directory_user_id = local.identity_management_type == "EXISTING_DIRECTORY" ? each.value.directory_user_id : null
  password          = local.identity_management_type == "CONNECT_MANAGED" ? random_password.this[each.key].result : null

  hierarchy_group_id = each.value.hierarchy_group_id != "" ? each.value.hierarchy_group_id : null

  routing_profile_id = each.value.routing_profile_id != null && each.value.routing_profile_id != "" ? each.value.routing_profile_id : data.aws_connect_routing_profile.this[each.key].routing_profile_id

  security_profile_ids = try(length(each.value.security_profile_ids) > 0, false) ? each.value.security_profile_ids : [data.aws_connect_security_profile.this[each.key].security_profile_id]

  identity_info {
    first_name      = each.value.identity_info.first_name
    last_name       = each.value.identity_info.last_name
    email           = local.identity_management_type == "SAML" ? null : each.value.identity_info.email
    secondary_email = each.value.identity_info.secondary_email
  }

  phone_config {
    phone_type                    = each.value.phone_config.phone_type
    desk_phone_number             = each.value.phone_config.desk_phone_number
    after_contact_work_time_limit = each.value.phone_config.after_contact_work_time_limit
    auto_accept                   = each.value.phone_config.auto_accept
  }

  tags = var.tags
}
