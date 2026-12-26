variable "aws_instance_id" {
  description = "(Required) AWS Instance ID."
  type        = string
}

variable "users_info" {
  description = "User information, optional params depends on your instance `identity_management_type`. See [the documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/connect_user) for more information on which type support which options. The `user_type` is an abstraction and should be matching name as existing security profile and the user will be attached that existing security profile by default."
  type = list(object({
    name              = string           # required
    directory_user_id = optional(string) # required for EXISTING_DIRECTORY, but error for SAML
    description       = optional(string) # optional

    hierarchy_group_id = optional(string)

    # only one of the following two are required, id takes precedence
    security_profile_ids  = optional(list(string))
    security_profile_name = optional(string) # should be existing seucrity profile name so that user could be attached to that security profile without requiring id (this queries data source by name so you don't have to)

    # only one of the following two are required, id takes precedence
    routing_profile_id   = optional(string)
    routing_profile_name = optional(string) # should be existing routing profile name so that user could be attached to that routing profile without requiring id (this queries data source by name so you don't have to)

    # the following goes to identity_info block
    identity_info = object({
      first_name      = optional(string) # required for SAML
      last_name       = optional(string) # required for SAML
      email           = optional(string) # error for SAML
      secondary_email = optional(string) # optional for SAML
    })

    # the following goes to phone_config block
    phone_config = object({
      phone_type                    = string           # valid values are DESK_PHONE and SOFT_PHONE
      desk_phone_number             = optional(string) # required if phone_type is DESK_PHONE
      after_contact_work_time_limit = optional(number)
      auto_accept                   = optional(bool)
    })
  }))
}

variable "tags" {
  description = "Tags to apply to this queue."
  type        = map(string)
  default     = null
}
