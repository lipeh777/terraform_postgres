output "roles" {
  description = "Information about created roles"
  value = {
    for name, role in postgresql_role.this : name => {
      name                = role.name
      login               = role.login
      superuser           = role.superuser
      create_database     = role.create_database
      create_role         = role.create_role
      inherit             = role.inherit
      replication         = role.replication
      connection_limit    = role.connection_limit
      encrypted_password  = role.encrypted_password
      valid_until         = role.valid_until
      statement_timeout   = role.statement_timeout
      search_path         = role.search_path
    }
  }
  sensitive = false
}

output "role_names" {
  description = "List of created role names"
  value       = [for role in postgresql_role.this : role.name]
}

output "database_grants" {
  description = "Information about database grants"
  value = {
    for key, grant in postgresql_grant.database_grants : key => {
      database    = grant.database
      role        = grant.role
      schema      = grant.schema
      object_type = grant.object_type
      privileges  = grant.privileges
    }
  }
}

output "schema_grants" {
  description = "Information about schema grants"
  value = {
    for key, grant in postgresql_grant.schema_grants : key => {
      database   = grant.database
      role       = grant.role
      schema     = grant.schema
      privileges = grant.privileges
    }
  }
}

output "table_grants" {
  description = "Information about table grants"
  value = {
    for key, grant in postgresql_grant.table_grants : key => {
      database   = grant.database
      role       = grant.role
      schema     = grant.schema
      privileges = grant.privileges
    }
  }
}