# PostgreSQL Terraform Infrastructure

Este projeto Terraform fornece módulos reutilizáveis para gerenciar infraestrutura PostgreSQL, incluindo criação de bancos de dados, roles, usuários e permissões.

## 🏗️ Estrutura do Projeto

```
.
├── main.tf                    # Arquivo principal que integra todos os módulos
├── variables.tf               # Variáveis principais
├── outputs.tf                 # Outputs principais
├── versions.tf                # Configuração do provider
├── modules/
│   ├── database/              # Módulo para criação de bancos de dados
│   ├── roles/                 # Módulo para gerenciamento de roles
│   └── users/                 # Módulo para gerenciamento de usuários
├── examples/
│   └── local-infrastructure/  # Exemplo de uso para infraestrutura local
├── secrets/                   # Diretório para arquivos de senhas (não versionado)
└── templates/                 # Templates para geração de arquivos
```

## 🚀 Funcionalidades

- ✅ **Criação de bancos de dados** com configurações personalizáveis
- ✅ **Gerenciamento de roles** com grants específicos
- ✅ **Criação de usuários** com **senhas geradas automaticamente**
- ✅ **Arquivo de senhas** gerado automaticamente com permissões seguras
- ✅ **Grants de roles para usuários**
- ✅ **Módulos reutilizáveis** para diferentes ambientes
- ✅ **Validações** de entrada para nomes e configurações
- ✅ **Segurança** com permissões de arquivo adequadas (0600)
- ✅ **Senhas aleatórias** com caracteres especiais, números e letras

## 📋 Pré-requisitos

1. **Terraform** >= 1.0
2. **PostgreSQL** em execução (local ou remoto)
3. **Provider cyrilgdn/postgresql** ~> 1.21

## 🛠️ Instalação e Uso

### 1. Clone ou copie os arquivos

```bash
# Se usando git
git clone <repository-url>
cd postgres-terraform

# Ou copie os arquivos para seu diretório de trabalho
```

### 2. Configure as variáveis

Crie um arquivo `terraform.tfvars`:

```hcl
# Conexão PostgreSQL
postgres_host     = "localhost"
postgres_port     = 5432
postgres_database = "postgres"
postgres_username = "postgres"
postgres_password = "sua_senha_admin"

# Bancos de dados a criar
databases = [
  {
    name     = "app_production"
    owner    = "app_admin"
    encoding = "UTF8"
  },
  {
    name     = "app_development"
    owner    = "app_admin"
    encoding = "UTF8"
  }
]

# Roles a criar
roles = [
  {
    name       = "app_admin"
    login      = false
    createdb   = true
    inherit    = true
  },
  {
    name       = "app_read_write"
    login      = false
    inherit    = true
  }
]

# Usuários a criar (senhas geradas automaticamente)
users = [
  {
    name             = "app_user"
    login            = true
    connection_limit = 10
    roles            = ["app_read_write"]
  }
]

# Configuração de senhas
password_length = 20  # Gerar senhas de 20 caracteres
```

### 3. Execute o Terraform

```bash
# Inicializar
terraform init

# Planejar
terraform plan

# Aplicar
terraform apply
```

## 📁 Módulos

### Database Module

Cria bancos de dados PostgreSQL com configurações personalizáveis.

**Variáveis:**
- `databases`: Lista de bancos de dados a criar

**Outputs:**
- `databases`: Informações dos bancos criados
- `database_names`: Lista de nomes dos bancos

### Roles Module

Gerencia roles PostgreSQL com grants específicos.

**Variáveis:**
- `roles`: Lista de roles a criar
- `database_grants`: Grants de banco de dados
- `schema_grants`: Grants de schema
- `table_grants`: Grants de tabela

**Outputs:**
- `roles`: Informações das roles criadas
- `role_names`: Lista de nomes das roles

### Users Module

Cria usuários PostgreSQL e gera arquivo de senhas.

**Variáveis:**
- `users`: Lista de usuários a criar
- `passwords_file_path`: Caminho do arquivo de senhas

**Outputs:**
- `users`: Informações dos usuários (sem senhas)
- `user_names`: Lista de nomes dos usuários
- `passwords_file_path`: Caminho do arquivo de senhas

## 🔐 Segurança

### Arquivo de Senhas

As senhas dos usuários são **geradas automaticamente** e salvas em `./secrets/user_passwords.txt` com:
- **Permissões 0600** (leitura/escrita apenas para o proprietário)
- **Senhas seguras** geradas com caracteres especiais, números e letras
- **Formato estruturado** com informações dos usuários
- **Exemplos de conexão** para cada usuário

### Boas Práticas

1. **Não versione** o diretório `secrets/`
2. **Senhas são geradas automaticamente** com comprimento configurável (padrão: 16 caracteres)
3. **Limite conexões** por usuário
4. **Aplique princípio do menor privilégio**
5. **Monitore acessos** regularmente
6. **Para regenerar senhas**: `terraform apply -replace="module.users.random_password.user_passwords"`

## 📖 Exemplo Completo

Veja o exemplo em `examples/local-infrastructure/` para uma configuração completa de infraestrutura local.

### Executar o Exemplo

```bash
cd examples/local-infrastructure/

# Copiar e editar variáveis
cp terraform.tfvars.example terraform.tfvars
# Edite terraform.tfvars com suas configurações

# Executar
terraform init
terraform plan
terraform apply
```

## 🔧 Configurações Avançadas

### Grants Personalizados

```hcl
# Grants de banco de dados
database_grants = [
  {
    database   = "app_production"
    role       = "app_admin"
    privileges = ["ALL"]
  }
]

# Grants de schema
schema_grants = [
  {
    database   = "app_production"
    role       = "app_read_write"
    schema     = "public"
    privileges = ["USAGE", "CREATE"]
  }
]

# Grants de tabela
table_grants = [
  {
    database   = "app_production"
    role       = "app_read_only"
    schema     = "public"
    privileges = ["SELECT"]
  }
]
```

### Configurações de Role

```hcl
roles = [
  {
    name                = "custom_role"
    login               = true
    superuser           = false
    createdb            = true
    createrole          = false
    inherit             = true
    replication         = false
    bypass_row_security = false
    connection_limit    = 5
    statement_timeout   = 30000
    search_path         = ["public", "app_schema"]
  }
]
```

## 🚨 Troubleshooting

### Problemas Comuns

1. **Erro de conexão**: Verifique host, porta e credenciais
2. **Permissões insuficientes**: Usuário precisa de privilégios adequados
3. **Banco já existe**: Use `terraform import` para recursos existentes
4. **Arquivo de senhas não criado**: Verifique permissões do diretório

### Logs e Debug

```bash
# Habilitar logs detalhados
export TF_LOG=DEBUG
terraform apply

# Verificar estado
terraform show
terraform state list
```

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature
3. Commit suas mudanças
4. Push para a branch
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo LICENSE para detalhes.

## 📞 Suporte

Para dúvidas ou problemas:
1. Verifique a documentação
2. Consulte os exemplos
3. Abra uma issue no repositório