output "databases" {
  description = "Information about created databases"
  value       = module.databases.databases
}

output "roles" {
  description = "Information about created roles"
  value       = module.roles.roles
  sensitive   = false
}

output "users" {
  description = "Information about created users (passwords excluded)"
  value       = module.users.users
  sensitive   = false
}

output "user_passwords_file" {
  description = "Path to the file containing user passwords"
  value       = module.users.passwords_file_path
}

output "database_names" {
  description = "List of created database names"
  value       = module.databases.database_names
}

output "role_names" {
  description = "List of created role names"
  value       = module.roles.role_names
}

output "user_names" {
  description = "List of created user names"
  value       = module.users.user_names
}