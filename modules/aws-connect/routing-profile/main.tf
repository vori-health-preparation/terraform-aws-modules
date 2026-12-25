data "aws_connect_queue" "default" {
  count       = var.default_queue_as_default_outbound_queue ? 1 : 0
  instance_id = var.aws_instance_id
  name        = "BasicQueue"
}

resource "aws_connect_routing_profile" "this" {
  instance_id               = var.aws_instance_id
  name                      = var.name
  default_outbound_queue_id = var.default_queue_as_default_outbound_queue ? data.aws_connect_queue.default[0] : var.default_outbound_queue_id
  description               = var.description

  dynamic "media_concurrencies" {
    for_each = length(var.media_concurrencies) > 0 ? var.media_concurrencies : []
    content {
      channel     = each.key.channel
      concurrency = each.key.concurrency
      cross_channel_behavior {
        behavior_type = each.key.cross_channel_behavior_type
      }
    }
  }

  # if no queue_configs is specified, the profile only supports outgoing call
  dynamic "queue_configs" {
    for_each = length(var.queue_configs) > 0 ? var.queue_configs : []
    content {
      channel  = each.key.channel
      delay    = each.key.delay
      priority = each.key.priority
      queue_id = each.key.queue_id
    }
  }

  tags = var.tags
}
