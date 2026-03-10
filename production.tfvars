# production.tfvars
# Production environment — uses standard ports
# Run with: terraform apply -var-file="production.tfvars"

project_name  = "iris-devops"
environment   = "production"
api_port      = 80
nginx_port    = 443
model_version = "1.0.0"