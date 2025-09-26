variable "roles" {
  description = "List of roles to create"
  type = list(object({
    name                = string
    login               = optional(bool, false)
    superuser           = optional(bool, false)
    createdb            = optional(bool, false)
    createrole          = optional(bool, false)
    inherit             = optional(bool, true)
    replication         = optional(bool, false)
    bypass_row_security = optional(bool, false)
    connection_limit    = optional(number, -1)
    encrypted_password  = optional(bool, true)
    password            = optional(string)
    valid_until         = optional(string)
    skip_drop_role      = optional(bool, false)
    skip_reassign_owned = optional(bool, false)
    statement_timeout   = optional(number)
    search_path         = optional(list(string))
  }))
  default = []

  validation {
    condition = alltrue([
      for role in var.roles : can(regex("^[a-zA-Z_][a-zA-Z0-9_]*$", role.name))
    ])
    error_message = "Role names must start with a letter or underscore and contain only letters, numbers, and underscores."
  }
}

variable "database_grants" {
  description = "List of database grants to apply to roles"
  type = list(object({
    database    = string
    role        = string
    privileges  = list(string)
    schema      = optional(string)
    object_type = optional(string, "database")
  }))
  default = []
}

variable "schema_grants" {
  description = "List of schema grants to apply to roles"
  type = list(object({
    database   = string
    role       = string
    schema     = string
    privileges = list(string)
  }))
  default = []
}

variable "table_grants" {
  description = "List of table grants to apply to roles"
  type = list(object({
    database   = string
    role       = string
    schema     = string
    privileges = list(string)
  }))
  default = []
}