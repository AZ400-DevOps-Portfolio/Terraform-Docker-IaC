# main.tf
# Root Terraform configuration for the Docker infrastructure stack.
# This file defines the core infrastructure — network, containers, and volumes.
#
# To apply this infrastructure locally:
#   terraform init
#   terraform plan
#   terraform apply
#
# To tear it all down:
#   terraform destroy

terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
  required_version = ">= 1.0"
}

provider "docker" {}

# ─────────────────────────────────────────────
# NETWORK
# Isolated Docker network for all containers
# Containers communicate by name inside this network
# ─────────────────────────────────────────────
resource "docker_network" "app_network" {
  name = "${var.project_name}-${var.environment}-network"

  labels {
    label = "project"
    value = var.project_name
  }

  labels {
    label = "environment"
    value = var.environment
  }
}

# ─────────────────────────────────────────────
# VOLUME
# Persistent storage for app data
# Survives container restarts and redeployments
# ─────────────────────────────────────────────
resource "docker_volume" "app_data" {
  name = "${var.project_name}-${var.environment}-data"

  labels {
    label = "project"
    value = var.project_name
  }
}

# ─────────────────────────────────────────────
# IRIS MODEL API CONTAINER
# Pulls our ML model image from Docker Hub
# and runs it inside the isolated network
# ─────────────────────────────────────────────
resource "docker_image" "iris_api" {
  name         = "lindiwe22/iris-model-api:latest"
  keep_locally = false
}

resource "docker_container" "iris_api" {
  name  = "${var.project_name}-${var.environment}-api"
  image = docker_image.iris_api.image_id

  # Connect to isolated network
  networks_advanced {
    name = docker_network.app_network.name
  }

  # Mount persistent volume
  volumes {
    volume_name    = docker_volume.app_data.name
    container_path = "/app/data"
  }

  # Expose port based on environment
  ports {
    internal = 8000
    external = var.api_port
  }

  # Environment variables injected at runtime
  env = [
    "APP_ENV=${var.environment}",
    "MODEL_VERSION=${var.model_version}"
  ]

  # Health check — restarts container if API stops responding
  healthcheck {
    test         = ["CMD", "curl", "-f", "http://localhost:8000/health"]
    interval     = "30s"
    timeout      = "10s"
    retries      = 3
    start_period = "15s"
  }

  restart = "unless-stopped"

  labels {
    label = "project"
    value = var.project_name
  }

  labels {
    label = "environment"
    value = var.environment
  }
}

# ─────────────────────────────────────────────
# NGINX REVERSE PROXY CONTAINER
# Sits in front of the API
# Handles routing, SSL termination in production
# ─────────────────────────────────────────────
resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = false
}

resource "docker_container" "nginx" {
  name  = "${var.project_name}-${var.environment}-nginx"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.app_network.name
  }

  ports {
    internal = 80
    external = var.nginx_port
  }

  volumes {
    host_path      = abspath("${path.module}/nginx/nginx.conf")
    container_path = "/etc/nginx/nginx.conf"
    read_only      = true
  }

  restart = "unless-stopped"

  labels {
    label = "project"
    value = var.project_name
  }

  labels {
    label = "environment"
    value = var.environment
  }

  depends_on = [docker_container.iris_api]
}