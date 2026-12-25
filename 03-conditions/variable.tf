variable environment {
    type = string
    default = "dev"
    validation {
      condition     = contains(["dev", "prod"], var.environment)
      error_message = "Allowed values are dev or prod."
  }
}