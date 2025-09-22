terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

module "lamp_stack" {
  source = "../../modules/lamp-stack"
  
  environment         = var.environment
  mysql_root_password = var.mysql_root_password
  mysql_database      = var.mysql_database
  mysql_user          = var.mysql_user
  mysql_password      = var.mysql_password
  mysql_port          = var.mysql_port
  apache_port         = var.apache_port
  data_directory      = var.data_directory
  php_version         = var.php_version
  mysql_version       = var.mysql_version
  apache_version      = var.apache_version
}
