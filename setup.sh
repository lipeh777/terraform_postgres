#!/bin/bash

# PostgreSQL Terraform Setup Script
# Este script facilita a inicialização do projeto

set -e

echo "🚀 PostgreSQL Terraform Setup"
echo "=============================="

# Verificar se o Terraform está instalado
if ! command -v terraform &> /dev/null; then
    echo "❌ Terraform não encontrado. Por favor, instale o Terraform primeiro."
    echo "   Visite: https://www.terraform.io/downloads.html"
    exit 1
fi

echo "✅ Terraform encontrado: $(terraform version | head -n1)"

# Criar diretório secrets se não existir
if [ ! -d "secrets" ]; then
    echo "📁 Criando diretório secrets..."
    mkdir -p secrets
    chmod 700 secrets
fi

# Verificar se existe arquivo de variáveis
if [ ! -f "terraform.tfvars" ]; then
    echo "📝 Arquivo terraform.tfvars não encontrado."
    echo "   Você pode usar o exemplo em examples/local-infrastructure/terraform.tfvars.example"
    echo "   ou criar um novo arquivo terraform.tfvars com suas configurações."
fi

# Inicializar Terraform
echo "🔧 Inicializando Terraform..."
terraform init

echo ""
echo "✅ Setup concluído!"
echo ""
echo "📋 Próximos passos:"
echo "   1. Configure suas variáveis em terraform.tfvars"
echo "   2. Execute: terraform plan"
echo "   3. Execute: terraform apply"
echo ""
echo "📖 Para mais informações, consulte o README.md"
echo ""
echo "🔐 Lembre-se:"
echo "   - As senhas dos usuários serão salvas em secrets/user_passwords.txt"
echo "   - Não versione o diretório secrets/"
echo "   - Use senhas fortes (mínimo 8 caracteres)"