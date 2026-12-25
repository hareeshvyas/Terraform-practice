

resource "aws_instance" "roboshop" {
  for_each = var.instances
  ami = "ami-0055977a6e828a4f4"
  instance_type = each.value.instance_type
  security_groups = [aws_security_group.common.name , aws_security_group.roboshop[each.key].name]
  tags = {
     Name = "${var.project}-${var.environment}-${each.key}"
  }
  
}


resource "aws_security_group" "common" {
  name        = "${var.project}-${var.environment}-common"
  description = "common sg to all instances"
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
}
  tags = {
    Name = "${var.project}-${var.environment}-common"
  }
}



resource "aws_security_group" "roboshop" {
  for_each = var.instances
  name        = "${var.project}-${var.environment}-${each.key}"
  description = "component sg to all instances"

  ingress {
    from_port   = each.value.port_number
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
}
  tags = {
    Name = "${var.project}-${var.environment}-${each.key}"
  }
}