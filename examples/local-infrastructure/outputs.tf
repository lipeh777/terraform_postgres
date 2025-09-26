output "databases_created" {
  description = "List of databases created"
  value       = module.postgres_infrastructure.databases
}

output "roles_created" {
  description = "List of roles created"
  value       = module.postgres_infrastructure.roles
}

output "users_created" {
  description = "List of users created (passwords excluded)"
  value       = module.postgres_infrastructure.users
}

output "passwords_file_location" {
  description = "Location of the file containing user passwords"
  value       = module.postgres_infrastructure.user_passwords_file
}