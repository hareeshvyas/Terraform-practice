resource "aws_route53_record" "roboshop" {
  #count = 3
  #count   = length(var.instances)
  for_each = aws_instance.roboshop
  zone_id =  var.zone_id
  name    = "${each.key}.${var.domain_name}"
  type    = "A"
  ttl     = 300
  records = [each.value.private_ip]
  allow_overwrite = true
}


resource "aws_route53_record" "frontend" {
  #count = 3
  count   =  contains(keys(var.instances), "frontend") ? 1 : 0
  zone_id =  var.zone_id
  name    = "var.domain_name"
  type    = "A"
  ttl     = 300
  records = lookup(aws_instance.roboshop, "frontend").public_ip
  allow_overwrite = true
}