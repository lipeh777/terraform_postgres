# Exemplo: Infraestrutura Local PostgreSQL

Este exemplo demonstra como usar os módulos PostgreSQL Terraform para configurar uma infraestrutura completa de banco de dados local.

## 🎯 O que este exemplo cria

### Bancos de Dados
- `app_production` - Banco principal da aplicação
- `app_development` - Banco de desenvolvimento
- `analytics` - Banco para análises

### Roles
- `app_admin` - Administrador da aplicação (pode criar DBs)
- `app_read_write` - Leitura e escrita na aplicação
- `app_read_only` - Apenas leitura na aplicação
- `analytics_admin` - Administrador de analytics
- `analytics_read_only` - Apenas leitura em analytics

### Usuários (com senhas geradas automaticamente)
- `app_user` - Usuário principal da aplicação (read/write)
- `app_readonly` - Usuário somente leitura
- `analytics_user` - Usuário para analytics
- `developer` - Usuário para desenvolvimento

**Nota:** Todas as senhas são geradas automaticamente e salvas em `secrets/user_passwords.txt`

## 🚀 Como usar

### 1. Pré-requisitos

Certifique-se de ter:
- PostgreSQL rodando localmente na porta 5432
- Usuário `postgres` com privilégios administrativos
- Terraform instalado

### 2. Configuração

```bash
# Copie o arquivo de exemplo
cp terraform.tfvars.example terraform.tfvars

# Edite com sua senha do PostgreSQL
nano terraform.tfvars
```

### 3. Execução

```bash
# Inicializar
terraform init

# Verificar o plano
terraform plan

# Aplicar as mudanças
terraform apply
```

### 4. Verificação

Após a execução, você pode verificar:

```bash
# Ver outputs
terraform output

# Conectar com um usuário criado
psql -h localhost -p 5432 -U app_user -d app_production

# Ver arquivo de senhas
cat ../../secrets/user_passwords.txt
```

## 🔐 Segurança

- As senhas são geradas e salvas em `../../secrets/user_passwords.txt`
- O arquivo tem permissões 0600 (apenas proprietário pode ler/escrever)
- Não versione o arquivo de senhas
- Use senhas fortes em produção

## 🛠️ Personalização

Você pode modificar:
- Nomes dos bancos de dados
- Configurações de roles
- Senhas dos usuários
- Grants e permissões

## 📊 Estrutura de Permissões

```
app_production
├── app_admin (ALL privileges)
├── app_read_write (SELECT, INSERT, UPDATE, DELETE)
└── app_read_only (SELECT only)

analytics
├── analytics_admin (ALL privileges)
└── analytics_read_only (SELECT only)
```

## 🧹 Limpeza

Para remover todos os recursos criados:

```bash
terraform destroy
```

**⚠️ Atenção**: Isso removerá todos os bancos de dados e usuários criados!