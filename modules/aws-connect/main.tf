###########################################################
# Connect Instance
###########################################################

resource "aws_connect_instance" "this" {
  identity_management_type = var.identity_management_type
  inbound_calls_enabled    = true
  instance_alias           = var.instance_alias
  outbound_calls_enabled   = true
  tags                     = var.tags
}

###########################################################
# User Management
###########################################################

data "aws_connect_security_profile" "admin" {
  count       = var.create_admin_user ? 1 : 0
  instance_id = aws_connect_instance.this.id
  name        = "Admin"
}

data "aws_connect_routing_profile" "basic" {
  count       = var.create_admin_user ? 1 : 0
  instance_id = aws_connect_instance.this.id
  name        = "Basic Routing Profile"
}

# admin at creation time
# caller is expected to read https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/connect_user before using this
resource "aws_connect_user" "admin" {
  count              = var.create_admin_user ? 1 : 0
  instance_id        = aws_connect_instance.this.id
  name               = var.admin_user_info.name
  password           = contains(["SAML", "EXISTING_DIRECTORY"], var.identity_management_type) ? null : var.admin_user_info.password
  routing_profile_id = data.aws_connect_routing_profile.basic[0].routing_profile_id

  security_profile_ids = [
    data.aws_connect_security_profile.admin[0].security_profile_id
  ]

  identity_info {
    first_name      = var.admin_user_info.identity_info.first_name
    last_name       = var.admin_user_info.identity_info.last_name
    email           = var.identity_management_type == "SAML" ? null : var.admin_user_info.identity_info.email
    secondary_email = var.admin_user_info.identity_info.secondary_email
  }

  phone_config {
    after_contact_work_time_limit = 0
    phone_type                    = "SOFT_PHONE"
  }
}
