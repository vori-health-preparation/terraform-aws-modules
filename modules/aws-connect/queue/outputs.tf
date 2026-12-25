output "queue_info" {
  description = "Queue Identifiers"
  value = {
    arn      = aws_connect_queue.this.arn
    queue_id = aws_connect_queue.this.queue_id
    id       = aws_connect_queue.this.id
  }
}
