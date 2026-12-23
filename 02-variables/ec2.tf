resource "aws_instance" "web" {
  ami = var.ami_id
  instance_type = var.instance_type
  security_groups = [aws_security_group.allow_all_ip.name]
  tags =  var.EC2tags
  
}


resource "aws_security_group" "allow_all_ip" {
  name        = "allow_all_ip"
  description = "Allow all IP"

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidr
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidr
}
  tags = {
    Name = "my_security_group"
  }
}