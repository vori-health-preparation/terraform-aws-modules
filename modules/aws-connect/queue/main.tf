data "aws_connect_hours_of_operation" "default" {
  count       = var.default_hours_of_operation ? 1 : 0
  instance_id = var.aws_instance_id
  name        = "Basic Hours"
}

resource "aws_connect_queue" "this" {
  instance_id           = var.aws_instance_id
  name                  = var.name
  description           = var.description
  hours_of_operation_id = var.default_hours_of_operation ? data.aws_connect_hours_of_operation.default[0].hours_of_operation_id : var.hours_of_operation_id
  max_contacts          = var.max_contacts
  status                = var.status
  dynamic "outbound_caller_config" {
    for_each = anytrue([
      var.outbound_caller_config.outbound_caller_id_name != null,
      var.outbound_caller_config.outbound_caller_id_number_id != null,
      var.outbound_caller_config.outbound_flow_id != null,
    ]) ? [var.outbound_caller_config] : []

    content {
      outbound_caller_id_name      = outbound_caller_config.value.outbound_caller_id_name
      outbound_caller_id_number_id = outbound_caller_config.value.outbound_caller_id_number_id
      outbound_flow_id             = outbound_caller_config.value.outbound_flow_id
    }
  }
  quick_connect_ids = var.quick_connect_ids
  tags              = var.tags
}
