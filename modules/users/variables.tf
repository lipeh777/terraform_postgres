variable "users" {
  description = "List of users to create (passwords will be generated automatically)"
  type = list(object({
    name                = string
    login               = optional(bool, true)
    superuser           = optional(bool, false)
    createdb            = optional(bool, false)
    createrole          = optional(bool, false)
    inherit             = optional(bool, true)
    replication         = optional(bool, false)
    bypass_row_security = optional(bool, false)
    connection_limit    = optional(number, -1)
    encrypted_password  = optional(bool, true)
    valid_until         = optional(string)
    roles               = optional(list(string), [])
  }))
  default = []

  validation {
    condition = alltrue([
      for user in var.users : can(regex("^[a-zA-Z_][a-zA-Z0-9_]*$", user.name))
    ])
    error_message = "User names must start with a letter or underscore and contain only letters, numbers, and underscores."
  }
}

variable "password_length" {
  description = "Length of generated passwords for users"
  type        = number
  default     = 16

  validation {
    condition     = var.password_length >= 8 && var.password_length <= 128
    error_message = "Password length must be between 8 and 128 characters."
  }
}

variable "passwords_file_path" {
  description = "Path to store user passwords file"
  type        = string
  default     = "./secrets/user_passwords.txt"
}