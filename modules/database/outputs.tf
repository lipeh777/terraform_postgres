output "databases" {
  description = "Information about created databases"
  value = {
    for name, db in postgresql_database.this : name => {
      name              = db.name
      owner             = db.owner
      template          = db.template
      encoding          = db.encoding
      lc_collate        = db.lc_collate
      lc_ctype          = db.lc_ctype
      tablespace_name   = db.tablespace_name
      connection_limit  = db.connection_limit
      allow_connections = db.allow_connections
    }
  }
}

output "database_names" {
  description = "List of created database names"
  value       = [for db in postgresql_database.this : db.name]
}