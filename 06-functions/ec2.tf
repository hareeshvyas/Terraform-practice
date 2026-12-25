resource "aws_instance" "roboshop" {
  ami = "ami-0055977a6e828a4f4"
  instance_type = "t3.micro"
  security_groups = [aws_security_group.allow_all_ip.name]
  tags = merge( var.common-tags, 
    {
      Name = "Roboshop server"
      component = "poc"
    }
    )
}


resource "aws_security_group" "allow_all_ip" {
  name        = "allow_all_ip"
  description = "Allow all IP"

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
  tags =  merge( var.common-tags, 
    {
      Name = "Roboshop security group"
      component = "poc"
    }
    )
    
  
}