variable "environment" {
    type = string
    default = "dev"
    validation {
      condition     = contains(["dev", "prod"], var.environment)
      error_message = "Allowed values are dev or prod."
  }
}

variable "project" {
    type = string
    default = "roboshop"
}

variable "instances" {
    type = list
    default = ["mongodb", "redis", "mysql", "rabbitmq", "catalogue", "user", "cart", "shipping", "payment", "frontend"]
}