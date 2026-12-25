variable "aws_instance_id" {
  description = "(Required) AWS Instance ID"
  type        = string
}

variable "name" {
  description = "(Required) Security Profile Name"
  type        = string
}

variable "description" {
  description = "Describe the purpose of this security profile"
  type        = string
  default     = null
}

variable "permissions" {
  description = "A list of permissions for this security profile"
  type        = list(string)
  default     = null
}

variable "tags" {
  description = "Tags to apply to this security profile"
  type        = map(string)
  default     = null
}
