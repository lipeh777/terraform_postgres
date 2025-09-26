# Create roles first (needed as database owners)
module "roles" {
  source = "./modules/roles"
  
  roles           = var.roles
  database_grants = var.database_grants
  schema_grants   = var.schema_grants
  table_grants    = var.table_grants
}

# Create databases (depends on roles for ownership)
module "databases" {
  source = "./modules/database"
  
  databases = var.databases
  
  depends_on = [module.roles]
}

# Create users with automatically generated passwords
module "users" {
  source = "./modules/users"
  
  users               = var.users
  password_length     = var.password_length
  passwords_file_path = "./secrets/user_passwords.txt"
  
  depends_on = [module.roles]
}