# resource "aws_instance" "web" {
#   count = 10
#   ami = "ami-0055977a6e828a4f4"
#   instance_type = var.environment == "dev" ? "t3.micro" : "t3.small"
#   security_groups = [aws_security_group.common.name]
#   tags = {
#      Name = "my server"
#   }
  
# }


# resource "aws_security_group" "common" {
#   name        = "${var.project}-${var.environment}"
#   description = "common sg to all instances"

#   ingress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
# }
#   tags = {
#     Name = "my_security_group"
#   }
# }

#every instance created with the same name my server, so we need to use count.index to make it unique.
# for both instance and security group so we need use count.index 
#create variable called instances in variable.tf file }


resource "aws_instance" "roboshop" {
  #count = 3
  count = length(var.instances)
  ami = "ami-0055977a6e828a4f4"
  instance_type = var.environment == "dev" ? "t3.micro" : "t3.small"
  security_groups = [aws_security_group.common.name , aws_security_group.roboshop[count.index].name]
  tags = {
     Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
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
  #count = 3
  count = length(var.instances)
  name        = "${var.project}-${var.environment}-${var.instances[count.index]}"
  description = "component sg to all instances"

  ingress {
    from_port   = 0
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
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
  }
}