#variable type is string
# This is how the string type variable is defined in terraform variable.tf file.
# what ever value in default will be used in ec2.tf or main.tf files.
variable "ami_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
    validation {
      condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
      error_message = "Allowed values are t3.micro, t3.small, or t3.medium."
  }
}   


# variable type is map

variable "EC2tags" {
    type = map
    default = {
        Name = "my server"
        Project = "learning terraform"
        Environment = "dev"
    }
}

# variable type is list

variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}