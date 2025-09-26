resource "postgresql_database" "this" {
  for_each = { for db in var.databases : db.name => db }

  name              = each.value.name
  owner             = each.value.owner
  template          = each.value.template
  encoding          = each.value.encoding
  lc_collate        = each.value.lc_collate
  lc_ctype          = each.value.lc_ctype
  tablespace_name   = each.value.tablespace_name
  connection_limit  = each.value.connection_limit
  allow_connections = each.value.allow_connections

  lifecycle {
    prevent_destroy = true
  }
}