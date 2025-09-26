resource "postgresql_role" "this" {
  for_each = { for role in var.roles : role.name => role }

  name                = each.value.name
  login               = each.value.login
  superuser           = each.value.superuser
  create_database     = each.value.createdb
  create_role         = each.value.createrole
  inherit             = each.value.inherit
  replication         = each.value.replication
  connection_limit    = each.value.connection_limit
  encrypted_password  = each.value.encrypted_password
  password            = each.value.password
  valid_until         = each.value.valid_until
  skip_drop_role      = each.value.skip_drop_role
  skip_reassign_owned = each.value.skip_reassign_owned
  statement_timeout   = each.value.statement_timeout
  search_path         = each.value.search_path

  lifecycle {
    ignore_changes = [password]
  }
}

# Database grants for roles
resource "postgresql_grant" "database_grants" {
  for_each = {
    for grant in var.database_grants : "${grant.role}-${grant.database}-${join(",", grant.privileges)}" => grant
  }

  database    = each.value.database
  role        = each.value.role
  schema      = each.value.schema
  object_type = each.value.object_type
  privileges  = each.value.privileges

  depends_on = [postgresql_role.this]
}

# Schema grants for roles
resource "postgresql_grant" "schema_grants" {
  for_each = {
    for grant in var.schema_grants : "${grant.role}-${grant.database}-${grant.schema}-${join(",", grant.privileges)}" => grant
  }

  database    = each.value.database
  role        = each.value.role
  schema      = each.value.schema
  object_type = "schema"
  privileges  = each.value.privileges

  depends_on = [postgresql_role.this]
}

# Table grants for roles
resource "postgresql_grant" "table_grants" {
  for_each = {
    for grant in var.table_grants : "${grant.role}-${grant.database}-${grant.schema}-${join(",", grant.privileges)}" => grant
  }

  database    = each.value.database
  role        = each.value.role
  schema      = each.value.schema
  object_type = "table"
  privileges  = each.value.privileges

  depends_on = [postgresql_role.this]
}