resource "aws_instance" "web" {
  ami = "ami-0055977a6e828a4f4"
  instance_type = var.environment == "dev" ? "t3.micro" : "t3.small"
  security_groups = [aws_security_group.allow_all_ip.name]
  tags = {
     Name = "my server"

  }
  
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
  tags = {
    Name = "my_security_group"
  }
}