# outputs.tf
# Defines what Terraform prints after a successful apply.
# Outputs are like return values — they surface useful information
# about the infrastructure that was just created.
# They can also be used as inputs to other Terraform modules.

output "network_name" {
  description = "Name of the Docker network"
  value       = docker_network.app_network.name
}

output "api_container_name" {
  description = "Name of the Iris Model API container"
  value       = docker_container.iris_api.name
}

output "api_url" {
  description = "URL to access the Iris Model API"
  value       = "http://localhost:${var.api_port}"
}

output "api_health_check" {
  description = "URL to check API health"
  value       = "http://localhost:${var.api_port}/health"
}

output "api_predict_endpoint" {
  description = "URL to make predictions"
  value       = "http://localhost:${var.api_port}/predict"
}

output "nginx_url" {
  description = "URL to access the app via Nginx reverse proxy"
  value       = "http://localhost:${var.nginx_port}"
}

output "nginx_container_name" {
  description = "Name of the Nginx container"
  value       = docker_container.nginx.name
}

output "volume_name" {
  description = "Name of the persistent data volume"
  value       = docker_volume.app_data.name
}

output "environment" {
  description = "Current deployment environment"
  value       = var.environment
}

output "deployment_summary" {
  description = "Summary of the deployed infrastructure"
  value = {
    project     = var.project_name
    environment = var.environment
    api_url     = "http://localhost:${var.api_port}"
    nginx_url   = "http://localhost:${var.nginx_port}"
    model       = var.model_version
  }
}