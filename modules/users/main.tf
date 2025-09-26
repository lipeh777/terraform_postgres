# Generate random passwords for users
resource "random_password" "user_passwords" {
  for_each = { for user in var.users : user.name => user }

  length  = var.password_length
  special = true
  upper   = true
  lower   = true
  numeric = true
}

# Create PostgreSQL users with generated passwords
resource "postgresql_role" "users" {
  for_each = { for user in var.users : user.name => user }

  name                = each.value.name
  login               = each.value.login
  superuser           = each.value.superuser
  create_database     = each.value.createdb
  create_role         = each.value.createrole
  inherit             = each.value.inherit
  replication         = each.value.replication
  connection_limit    = each.value.connection_limit
  encrypted_password  = each.value.encrypted_password
  password            = random_password.user_passwords[each.key].result
  valid_until         = each.value.valid_until

  lifecycle {
    ignore_changes = [password]
  }

  depends_on = [random_password.user_passwords]
}

# Grant roles to users
resource "postgresql_grant_role" "user_roles" {
  for_each = {
    for item in flatten([
      for user in var.users : [
        for role in user.roles : {
          user = user.name
          role = role
          key  = "${user.name}-${role}"
        }
      ]
    ]) : item.key => item
  }

  role             = each.value.role
  grant_role       = each.value.user
  with_admin_option = false

  depends_on = [postgresql_role.users]
}

# Create a local file with user passwords for secure storage
resource "local_file" "user_passwords" {
  count = length(var.users) > 0 ? 1 : 0
  
  filename = var.passwords_file_path
  content = templatefile("${path.module}/templates/passwords.tpl", {
    users_with_passwords = [
      for user in var.users : {
        name     = user.name
        password = random_password.user_passwords[user.name].result
        roles    = user.roles
      }
    ]
  })
  
  file_permission = "0600"
  
  lifecycle {
    ignore_changes = [content]
  }

  depends_on = [random_password.user_passwords]
}