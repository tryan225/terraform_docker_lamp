#!/bin/bash

# LAMP Stack Deployment Script
# Usage: ./deploy.sh [dev|prod] [plan|apply|destroy]

set -e

ENVIRONMENT=${1:-dev}
ACTION=${2:-apply}

if [[ "$ENVIRONMENT" != "dev" && "$ENVIRONMENT" != "prod" ]]; then
    echo "Error: Environment must be 'dev' or 'prod'"
    echo "Usage: $0 [dev|prod] [plan|apply|destroy]"
    exit 1
fi

if [[ "$ACTION" != "plan" && "$ACTION" != "apply" && "$ACTION" != "destroy" ]]; then
    echo "Error: Action must be 'plan', 'apply', or 'destroy'"
    echo "Usage: $0 [dev|prod] [plan|apply|destroy]"
    exit 1
fi

ENV_DIR="environments/$ENVIRONMENT"

echo "🚀 LAMP Stack Deployment"
echo "Environment: $ENVIRONMENT"
echo "Action: $ACTION"
echo "Directory: $ENV_DIR"
echo ""

# Check if directory exists
if [[ ! -d "$ENV_DIR" ]]; then
    echo "Error: Environment directory '$ENV_DIR' not found"
    exit 1
fi

# Change to environment directory
cd "$ENV_DIR"

# Initialize Terraform if needed
if [[ ! -d ".terraform" ]]; then
    echo "📦 Initializing Terraform..."
    terraform init
    echo ""
fi

# Execute the action
case $ACTION in
    "plan")
        echo "📋 Planning deployment..."
        terraform plan
        ;;
    "apply")
        echo "🚀 Applying configuration..."
        terraform apply -auto-approve
        echo ""
        echo "✅ Deployment complete!"
        if [[ "$ENVIRONMENT" == "dev" ]]; then
            echo "🌐 Development environment available at: http://localhost:8080"
        else
            echo "🌐 Production environment available at: http://localhost:80"
        fi
        ;;
    "destroy")
        echo "🗑️  Destroying environment..."
        terraform destroy -auto-approve
        echo ""
        echo "✅ Environment destroyed!"
        ;;
esac

echo ""
echo "📊 Current status:"
terraform output 2>/dev/null || echo "No outputs available"
