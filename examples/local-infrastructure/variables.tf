variable "postgres_admin_password" {
  description = "Password for the PostgreSQL admin user"
  type        = string
  sensitive   = true
}