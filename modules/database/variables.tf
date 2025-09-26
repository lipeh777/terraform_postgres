variable "databases" {
  description = "List of databases to create"
  type = list(object({
    name              = string
    owner             = optional(string)
    template          = optional(string, "template0")
    encoding          = optional(string, "UTF8")
    lc_collate        = optional(string, "C")
    lc_ctype          = optional(string, "C")
    tablespace_name   = optional(string)
    connection_limit  = optional(number, -1)
    allow_connections = optional(bool, true)
  }))
  default = []

  validation {
    condition = alltrue([
      for db in var.databases : can(regex("^[a-zA-Z_][a-zA-Z0-9_]*$", db.name))
    ])
    error_message = "Database names must start with a letter or underscore and contain only letters, numbers, and underscores."
  }
}