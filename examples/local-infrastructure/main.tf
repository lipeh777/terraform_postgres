# Example: Local PostgreSQL Infrastructure
# This example demonstrates how to use the PostgreSQL Terraform modules
# for a local development environment

terraform {
  required_version = ">= 1.0"
  
  required_providers {
    postgresql = {
      source  = "cyrilgdn/postgresql"
      version = "~> 1.21"
    }
  }
}

provider "postgresql" {
  host            = "localhost"
  port            = 5432
  database        = "postgres"
  username        = "postgres"
  password        = var.postgres_admin_password
  sslmode         = "disable"
  connect_timeout = 15
  superuser       = false
}

# Use the main module
module "postgres_infrastructure" {
  source = "../../"

  # PostgreSQL connection settings
  postgres_host     = "localhost"
  postgres_port     = 5432
  postgres_database = "postgres"
  postgres_username = "postgres"
  postgres_password = var.postgres_admin_password
  postgres_sslmode  = "disable"

  # Databases to create
  databases = [
    {
      name     = "app_production"
      owner    = "app_admin"
      encoding = "UTF8"
      template = "template0"
    },
    {
      name     = "app_development"
      owner    = "app_admin"
      encoding = "UTF8"
      template = "template0"
    },
    {
      name     = "analytics"
      owner    = "analytics_admin"
      encoding = "UTF8"
      template = "template0"
    }
  ]

  # Roles to create
  roles = [
    {
      name       = "app_admin"
      login      = false
      superuser  = false
      createdb   = true
      createrole = false
      inherit    = true
    },
    {
      name       = "app_read_write"
      login      = false
      superuser  = false
      createdb   = false
      createrole = false
      inherit    = true
    },
    {
      name       = "app_read_only"
      login      = false
      superuser  = false
      createdb   = false
      createrole = false
      inherit    = true
    },
    {
      name       = "analytics_admin"
      login      = false
      superuser  = false
      createdb   = true
      createrole = false
      inherit    = true
    },
    {
      name       = "analytics_read_only"
      login      = false
      superuser  = false
      createdb   = false
      createrole = false
      inherit    = true
    }
  ]

  # Users to create (passwords will be generated automatically)
  users = [
    {
      name             = "app_user"
      login            = true
      superuser        = false
      createdb         = false
      createrole       = false
      connection_limit = 10
      roles            = ["app_read_write"]
    },
    {
      name             = "app_readonly"
      login            = true
      superuser        = false
      createdb         = false
      createrole       = false
      connection_limit = 5
      roles            = ["app_read_only"]
    },
    {
      name             = "analytics_user"
      login            = true
      superuser        = false
      createdb         = false
      createrole       = false
      connection_limit = 3
      roles            = ["analytics_read_only"]
    },
    {
      name             = "developer"
      login            = true
      superuser        = false
      createdb         = true
      createrole       = false
      connection_limit = 5
      roles            = ["app_read_write"]
    }
  ]

  # Password configuration
  password_length = 20  # Generate 20-character passwords

  # Database grants
  database_grants = [
    {
      database   = "app_production"
      role       = "app_admin"
      privileges = ["ALL"]
    },
    {
      database   = "app_development"
      role       = "app_admin"
      privileges = ["ALL"]
    },
    {
      database   = "analytics"
      role       = "analytics_admin"
      privileges = ["ALL"]
    }
  ]

  # Schema grants
  schema_grants = [
    {
      database   = "app_production"
      role       = "app_read_write"
      schema     = "public"
      privileges = ["USAGE", "CREATE"]
    },
    {
      database   = "app_production"
      role       = "app_read_only"
      schema     = "public"
      privileges = ["USAGE"]
    },
    {
      database   = "app_development"
      role       = "app_read_write"
      schema     = "public"
      privileges = ["USAGE", "CREATE"]
    },
    {
      database   = "analytics"
      role       = "analytics_read_only"
      schema     = "public"
      privileges = ["USAGE"]
    }
  ]

  # Table grants
  table_grants = [
    {
      database   = "app_production"
      role       = "app_read_write"
      schema     = "public"
      privileges = ["SELECT", "INSERT", "UPDATE", "DELETE"]
    },
    {
      database   = "app_production"
      role       = "app_read_only"
      schema     = "public"
      privileges = ["SELECT"]
    },
    {
      database   = "app_development"
      role       = "app_read_write"
      schema     = "public"
      privileges = ["SELECT", "INSERT", "UPDATE", "DELETE"]
    },
    {
      database   = "analytics"
      role       = "analytics_read_only"
      schema     = "public"
      privileges = ["SELECT"]
    }
  ]
}