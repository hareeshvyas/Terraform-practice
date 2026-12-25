resource "aws_route53_record" "roboshop" {
  #count = 3
  count   = length(var.instances)
  zone_id =  var.zone_id
  name    = "${var.instances[count.index]}.${var.domain_name}"
  type    = "A"
  ttl     = 300
  records = [aws_instance.roboshop[count.index].private_ip]
  allow_overwrite = true
}


resource "aws_route53_record" "frontend" {
  #count = 3
  count   =  contains(var.instances, "frontend") ? 1 : 0
  zone_id =  var.zone_id
  name    = "var.domain_name"
  type    = "A"
  ttl     = 300
  records = [aws_instance.roboshop[index(var.instances, "frontend")].public_ip]
  allow_overwrite = true
}