###########################################################
# Connect Instance
###########################################################

variable "identity_management_type" {
  description = "(Required) Identity Mgt Type attached to the instance. Allowed Values are `SAML`, `CONNECT_MANAGED`, `EXISTING_DIRECTORY`"
  type        = string
}

variable "instance_alias" {
  description = "(Requried) Name of the instance"
  type        = string
}

variable "tags" {
  description = "(Optional) Tags for the instance resource"
  type        = map(string)
  default = {
  }
}

###########################################################
# User Management
###########################################################

variable "create_admin_user" {
  description = "Whether to create admin user while creating the instance"
  type        = bool
  default     = true
}

variable "admin_user_info" {
  description = "Admin user information if 'create_admin_user' is true (this is ignored when false)"
  default     = null
  type = object({
    name     = string
    password = optional(string)
    identity_info = object({
      first_name      = optional(string)
      last_name       = optional(string)
      email           = optional(string)
      secondary_email = optional(string)
    })
  })
}
