resource "aws_route53_record" "expense1" {
  count   = length(var.instance_names)
  zone_id = var.zone_id
  #backend.devsecoops.online
  name    = aws_instance.expense1[count.index] == "frontend" ? "${var.domain_name}" : "${var.instance_names[count.index]}.${var.domain_name}"
  type    = "A"
  ttl     = "1"
  records = aws_instance.expense1[count.index] == "frontend" ? [aws_instance.expense1[count.index].public_ip] : [aws_instance.expense1[count.index].private_ip]
}
