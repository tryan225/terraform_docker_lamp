variable "environment" {
  description = "Environment name (development or production)"
  type        = string
  default     = "development"
}

variable "mysql_root_password" {
  description = "MySQL root password"
  type        = string
  sensitive   = true
  default     = "rootpassword"
}

variable "mysql_database" {
  description = "MySQL database name"
  type        = string
  default     = "lamp_db"
}

variable "mysql_user" {
  description = "MySQL user name"
  type        = string
  default     = "lamp_user"
}

variable "mysql_password" {
  description = "MySQL user password"
  type        = string
  sensitive   = true
  default     = "lamp_password"
}

variable "mysql_port" {
  description = "MySQL external port"
  type        = number
  default     = 3306
}

variable "apache_port" {
  description = "Apache external port"
  type        = number
  default     = 8080
}

variable "data_directory" {
  description = "Directory for persistent data"
  type        = string
  default     = "./data"
}

variable "php_version" {
  description = "PHP version to use"
  type        = string
  default     = "8.2"
}

variable "mysql_version" {
  description = "MySQL version to use"
  type        = string
  default     = "8.0"
}

variable "apache_version" {
  description = "Apache version to use"
  type        = string
  default     = "2.4"
}
