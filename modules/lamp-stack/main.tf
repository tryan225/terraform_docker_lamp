terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# LAMP Stack Module
# This module creates a complete LAMP stack using Docker containers

# Create a custom network for the LAMP stack
resource "docker_network" "lamp_network" {
  name = "${var.environment}-lamp-network"
}

# MySQL Database Container
resource "docker_container" "mysql" {
  name  = "${var.environment}-mysql"
  image = docker_image.mysql.image_id
  
  env = [
    "MYSQL_ROOT_PASSWORD=${var.mysql_root_password}",
    "MYSQL_DATABASE=${var.mysql_database}",
    "MYSQL_USER=${var.mysql_user}",
    "MYSQL_PASSWORD=${var.mysql_password}"
  ]
  
  ports {
    internal = 3306
    external = var.mysql_port
  }
  
  volumes {
    host_path      = abspath("${var.data_directory}/mysql")
    container_path = "/var/lib/mysql"
  }
  
  networks_advanced {
    name = docker_network.lamp_network.name
  }
  
  restart = "unless-stopped"
}

# Apache Web Server Container
resource "docker_container" "apache" {
  name  = "${var.environment}-apache"
  image = docker_image.apache.image_id
  
  ports {
    internal = 80
    external = var.apache_port
  }
  
  volumes {
    host_path      = abspath("${var.data_directory}/apache/html")
    container_path = "/var/www/html"
  }
  
  volumes {
    host_path      = abspath("${var.data_directory}/apache/conf")
    container_path = "/etc/apache2/sites-available"
  }
  
  networks_advanced {
    name = docker_network.lamp_network.name
  }
  
  depends_on = [docker_container.mysql]
  restart    = "unless-stopped"
}

# PHP-FPM Container
resource "docker_container" "php" {
  name  = "${var.environment}-php"
  image = docker_image.php.image_id
  
  volumes {
    host_path      = abspath("${var.data_directory}/php")
    container_path = "/var/www/html"
  }
  
  networks_advanced {
    name = docker_network.lamp_network.name
  }
  
  depends_on = [docker_container.mysql]
  restart    = "unless-stopped"
}

# Pull Docker images
resource "docker_image" "mysql" {
  name = "mysql:8.0"
}

resource "docker_image" "apache" {
  name = "httpd:2.4"
}

resource "docker_image" "php" {
  name = "php:8.2-fpm"
}
