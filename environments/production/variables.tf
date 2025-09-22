variable "environment" {
  description = "Environment name"
  type        = string
}

variable "mysql_root_password" {
  description = "MySQL root password"
  type        = string
  sensitive   = true
}

variable "mysql_database" {
  description = "MySQL database name"
  type        = string
}

variable "mysql_user" {
  description = "MySQL user name"
  type        = string
}

variable "mysql_password" {
  description = "MySQL user password"
  type        = string
  sensitive   = true
}

variable "mysql_port" {
  description = "MySQL external port"
  type        = number
}

variable "apache_port" {
  description = "Apache external port"
  type        = number
}

variable "data_directory" {
  description = "Directory for persistent data"
  type        = string
}

variable "php_version" {
  description = "PHP version to use"
  type        = string
}

variable "mysql_version" {
  description = "MySQL version to use"
  type        = string
}

variable "apache_version" {
  description = "Apache version to use"
  type        = string
}
