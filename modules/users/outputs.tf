output "users" {
  description = "Information about created users (passwords excluded)"
  value = {
    for name, user in postgresql_role.users : name => {
      name                = user.name
      login               = user.login
      superuser           = user.superuser
      create_database     = user.create_database
      create_role         = user.create_role
      inherit             = user.inherit
      replication         = user.replication
      connection_limit    = user.connection_limit
      encrypted_password  = user.encrypted_password
      valid_until         = user.valid_until
    }
  }
  sensitive = false
}

output "user_names" {
  description = "List of created user names"
  value       = [for user in postgresql_role.users : user.name]
}

output "user_role_grants" {
  description = "Information about role grants to users"
  value = {
    for key, grant in postgresql_grant_role.user_roles : key => {
      user = grant.grant_role
      role = grant.role
    }
  }
}

output "passwords_file_path" {
  description = "Path to the file containing user passwords"
  value       = var.passwords_file_path
}