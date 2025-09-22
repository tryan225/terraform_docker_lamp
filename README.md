# LAMP Stack Terraform Infrastructure

This Terraform configuration creates a complete LAMP (Linux, Apache, MySQL, PHP) stack using Docker containers for local development and production environments.

## Architecture

The infrastructure includes:
- **Linux**: Docker containers running on your local machine
- **Apache**: HTTP web server (port 8080 for dev, port 80 for prod)
- **MySQL**: Database server (port 3306 for dev, port 3307 for prod)
- **PHP**: PHP-FPM for dynamic content processing

## Directory Structure

```
terraform/
├── main.tf                          # Root provider configuration
├── modules/
│   └── lamp-stack/
│       ├── main.tf                  # LAMP stack resources
│       ├── variables.tf             # Module variables
│       └── outputs.tf               # Module outputs
├── environments/
│   ├── development/
│   │   ├── main.tf                  # Dev environment configuration
│   │   ├── variables.tf             # Dev variables
│   │   └── terraform.tfvars         # Dev values
│   └── production/
│       ├── main.tf                  # Prod environment configuration
│       ├── variables.tf             # Prod variables
│       └── terraform.tfvars         # Prod values
└── data/
    ├── dev/
    │   └── apache/
    │       └── html/
    │           └── index.html        # Development "Hello World" page
    └── prod/
        └── apache/
            └── html/
                └── index.html        # Production "Hello World" page
```

## Prerequisites

1. **Docker**: Make sure Docker is installed and running
2. **Terraform**: Install Terraform (version 1.0+)
3. **Docker Socket Access**: Ensure your user has access to the Docker socket

## Quick Start

### 1. Initialize Terraform

```bash
# For development environment
cd environments/development
terraform init

# For production environment
cd environments/production
terraform init
```

### 2. Deploy Development Environment

```bash
cd environments/development

# Plan the deployment
terraform plan

# Apply the configuration
terraform apply
```

After deployment, visit: http://localhost:8080

### 3. Deploy Production Environment

```bash
cd environments/production

# Plan the deployment
terraform plan

# Apply the configuration
terraform apply
```

After deployment, visit: http://localhost:80

## Environment Differences

| Component | Development | Production |
|-----------|-------------|------------|
| Apache Port | 8080 | 80 |
| MySQL Port | 3306 | 3307 |
| MySQL Root Password | dev_root_password | prod_root_password_secure |
| MySQL User Password | dev_password | prod_password_secure |
| Data Directory | ./data/dev | ./data/prod |
| Network Name | development-lamp-network | production-lamp-network |

## Configuration

### Development Environment (`environments/development/terraform.tfvars`)

```hcl
environment = "development"
mysql_root_password = "dev_root_password"
mysql_database      = "dev_lamp_db"
mysql_user          = "dev_user"
mysql_password      = "dev_password"
mysql_port          = 3306
apache_port         = 8080
data_directory      = "./data/dev"
```

### Production Environment (`environments/production/terraform.tfvars`)

```hcl
environment = "production"
mysql_root_password = "prod_root_password_secure"
mysql_database      = "prod_lamp_db"
mysql_user          = "prod_user"
mysql_password      = "prod_password_secure"
mysql_port          = 3307
apache_port         = 80
data_directory      = "./data/prod"
```

## Usage Commands

### Development Environment

```bash
# Navigate to development environment
cd environments/development

# Initialize (first time only)
terraform init

# Plan changes
terraform plan

# Apply changes
terraform apply

# View outputs
terraform output

# Destroy environment
terraform destroy
```

### Production Environment

```bash
# Navigate to production environment
cd environments/production

# Initialize (first time only)
terraform init

# Plan changes
terraform plan

# Apply changes
terraform apply

# View outputs
terraform output

# Destroy environment
terraform destroy
```

## Accessing Services

### Web Interface
- **Development**: http://localhost:8080
- **Production**: http://localhost:80

### MySQL Database
- **Development**: 
  - Host: localhost
  - Port: 3306
  - Database: dev_lamp_db
  - User: dev_user
  - Password: dev_password

- **Production**:
  - Host: localhost
  - Port: 3307
  - Database: prod_lamp_db
  - User: prod_user
  - Password: prod_password_secure

## Data Persistence

Data is persisted in the following directories:
- **Development**: `./data/dev/`
- **Production**: `./data/prod/`

This includes:
- MySQL data files
- Apache web content
- PHP application files

## Customization

### Adding Custom Web Content

1. Place your HTML/PHP files in the appropriate data directory:
   - Development: `data/dev/apache/html/`
   - Production: `data/prod/apache/html/`

2. Apply the Terraform configuration to update the containers

### Modifying Database Configuration

1. Edit the `terraform.tfvars` file in your target environment
2. Run `terraform plan` to see changes
3. Run `terraform apply` to apply changes

### Changing Ports

1. Update the port variables in `terraform.tfvars`
2. Ensure the ports are not in use by other services
3. Apply the changes with `terraform apply`

## Cleanup

To completely remove the LAMP stack:

```bash
# For development
cd environments/development
terraform destroy

# For production
cd environments/production
terraform destroy
```

This will remove all containers, networks, and volumes created by Terraform.
