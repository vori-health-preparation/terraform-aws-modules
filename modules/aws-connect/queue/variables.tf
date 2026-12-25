variable "aws_instance_id" {
  description = "(Required) AWS Instance ID."
  type        = string
}

variable "name" {
  description = "(Required) Queue Name."
  type        = string
}

variable "default_hours_of_operation" {
  description = "Whether to use default hours of operation. If `false`, need to specify `hours_of_operation_id` and default is `true`."
  type        = bool
  default     = true
}

variable "hours_of_operation_id" {
  description = "Hours of operation id. Only Specify (Required) when `default_hours_of_operation` is `false` else ignored."
  type        = string
  default     = null
}

variable "description" {
  description = "Describe the purpose of this queue."
  type        = string
  default     = null
}

variable "max_contacts" {
  description = "Max num of contacts that can be in queue before considering it full."
  type        = number
  default     = null
}

variable "status" {
  description = "Status of Queue, either `ENABLED` or `DISABLED`."
  type        = string
  default     = null
}

variable "quick_connect_ids" {
  description = "List of quick connect IDs."
  type        = list(string)
  default     = null
}

variable "outbound_caller_config" {
  description = "Outbound Caller Config"
  type = object({
    outbound_caller_id_name      = optional(string)
    outbound_caller_id_number_id = optional(string)
    outbound_flow_id             = optional(string)
  })
  default = {} # if you set null, you can't access individual value, if you set {}, individual values are set null
}

variable "tags" {
  description = "Tags to apply to this queue."
  type        = map(string)
  default     = null
}
