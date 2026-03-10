# staging.tfvars
# Staging environment — mirrors production but on different ports
# Run with: terraform apply -var-file="staging.tfvars"

project_name  = "iris-devops"
environment   = "staging"
api_port      = 8001
nginx_port    = 8081
model_version = "1.0.0"