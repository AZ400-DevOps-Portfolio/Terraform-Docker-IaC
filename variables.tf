# variables.tf
# Defines all input variables for the infrastructure.
# Variables make the code reusable across environments —
# the same main.tf runs in dev, staging, and production
# just by changing these values.

variable "project_name" {
  description = "Name of the project — used to prefix all resource names"
  type        = string
  default     = "iris-devops"
}

variable "environment" {
  description = "Deployment environment — dev, staging, or production"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "production"], var.environment)
    error_message = "Environment must be dev, staging, or production."
  }
}

variable "api_port" {
  description = "External port for the Iris Model API"
  type        = number
  default     = 8000

  validation {
    condition     = var.api_port > 1024 && var.api_port < 65535
    error_message = "Port must be between 1024 and 65535."
  }
}

variable "nginx_port" {
  description = "External port for the Nginx reverse proxy"
  type        = number
  default     = 8080

  validation {
    condition     = var.nginx_port > 1024 && var.nginx_port < 65535
    error_message = "Port must be between 1024 and 65535."
  }
}

variable "model_version" {
  description = "Version of the ML model to deploy"
  type        = string
  default     = "1.0.0"
}