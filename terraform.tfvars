# terraform.tfvars
# This file sets the actual values for the variables defined in variables.tf.
# Think of variables.tf as the "schema" and terraform.tfvars as the "data".
#
# This file represents the DEVELOPMENT environment configuration.
# In a real pipeline you would have:
#   terraform.tfvars        → dev (this file, committed to git)
#   staging.tfvars          → staging (committed to git)
#   production.tfvars       → production (committed to git)
#
# And apply each with:
#   terraform apply -var-file="staging.tfvars"
#   terraform apply -var-file="production.tfvars"

project_name  = "iris-devops"
environment   = "dev"
api_port      = 8000
nginx_port    = 8080
model_version = "1.0.0"