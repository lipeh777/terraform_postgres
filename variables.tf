# PostgreSQL Connection Variables
variable "postgres_host" {
  description = "PostgreSQL host"
  type        = string
  default     = "localhost"
}

variable "postgres_port" {
  description = "PostgreSQL port"
  type        = number
  default     = 5432
}

variable "postgres_database" {
  description = "PostgreSQL database name for connection"
  type        = string
  default     = "postgres"
}

variable "postgres_username" {
  description = "PostgreSQL username for connection"
  type        = string
  default     = "postgres"
}

variable "postgres_password" {
  description = "PostgreSQL password for connection"
  type        = string
  sensitive   = true
}

variable "postgres_sslmode" {
  description = "PostgreSQL SSL mode"
  type        = string
  default     = "disable"
}

variable "postgres_connect_timeout" {
  description = "PostgreSQL connection timeout"
  type        = number
  default     = 15
}

variable "postgres_superuser" {
  description = "Whether to use superuser privileges"
  type        = bool
  default     = false
}

# Database Configuration
variable "databases" {
  description = "List of databases to create"
  type = list(object({
    name     = string
    owner    = optional(string)
    encoding = optional(string, "UTF8")
    template = optional(string, "template0")
  }))
  default = []
}

# Roles Configuration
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
}

# Users Configuration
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
}

# Password Configuration
variable "password_length" {
  description = "Length of generated passwords for users"
  type        = number
  default     = 16

  validation {
    condition     = var.password_length >= 8 && var.password_length <= 128
    error_message = "Password length must be between 8 and 128 characters."
  }
}

# Database Grants Configuration
variable "database_grants" {
  description = "List of database grants to apply"
  type = list(object({
    database    = string
    role        = string
    privileges  = list(string)
    schema      = optional(string)
    object_type = optional(string, "database")
  }))
  default = []
}

# Schema Grants Configuration
variable "schema_grants" {
  description = "List of schema grants to apply"
  type = list(object({
    database   = string
    role       = string
    schema     = string
    privileges = list(string)
  }))
  default = []
}

# Table Grants Configuration
variable "table_grants" {
  description = "List of table grants to apply"
  type = list(object({
    database   = string
    role       = string
    schema     = string
    privileges = list(string)
  }))
  default = []
}