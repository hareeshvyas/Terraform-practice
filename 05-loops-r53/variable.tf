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
    default = ["mongodb", "redis", "frontend"]
}

variable zone_id {
  type = string
  default = "Z03345012TPZ3M9H1RPW1"
}

variable domain_name {
  type = string
  default = "tadipatri.online"
}