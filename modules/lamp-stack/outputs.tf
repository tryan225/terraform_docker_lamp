output "environment" {
  description = "Environment name"
  value       = var.environment
}

output "mysql_connection_info" {
  description = "MySQL connection information"
  value = {
    host     = "localhost"
    port     = var.mysql_port
    database = var.mysql_database
    user     = var.mysql_user
  }
  sensitive = false
}

output "apache_url" {
  description = "Apache web server URL"
  value       = "http://localhost:${var.apache_port}"
}

output "network_name" {
  description = "Docker network name"
  value       = docker_network.lamp_network.name
}

output "container_names" {
  description = "Names of created containers"
  value = {
    mysql = docker_container.mysql.name
    apache = docker_container.apache.name
    php    = docker_container.php.name
  }
}
