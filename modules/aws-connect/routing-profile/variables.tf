variable "aws_instance_id" {
  description = "(Required) AWS Instance ID."
  type        = string
}

variable "name" {
  description = "(Required) Routing Profile Name."
  type        = string
}

variable "description" {
  description = "Describe the purpose of this routing."
  type        = string
  default     = null
}

variable "default_queue_as_default_outbound_queue" {
  description = "Set default queue as default outbound queue."
  type        = bool
  default     = true
}

variable "default_outbound_queue_id" {
  description = "Default outbound queue id, only provide if `default_queue_as_default_outbound_queue` is `false`"
  type        = string
  default     = null
}

variable "media_concurrencies" {
  description = "Media Concurrency for this routing."
  type = list(object({
    channel                     = string
    concurrency                 = number
    cross_channel_behavior_type = optional(string)
  }))
}

variable "queue_configs" {
  description = "Inbound Queue Configurations for this routing profile."
  type = list(object({
    channel  = string
    delay    = number
    priority = number
    queue_id = string
  }))
  default = []
}

variable "tags" {
  description = "Tags to apply to this queue."
  type        = map(string)
  default     = null
}
