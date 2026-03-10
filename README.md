# 🏗️ Terraform Docker Infrastructure as Code — AZ-400 DevOps Portfolio

![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-Reverse%20Proxy-009639?style=for-the-badge&logo=nginx&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-CI%2FCD-2088FF?style=for-the-badge&logo=github-actions&logoColor=white)

> Infrastructure as Code project provisioning a full Docker stack using Terraform —
> demonstrating multi-environment deployments, reverse proxy configuration,
> and declarative infrastructure management.

---

## 📋 Table of Contents

- [Purpose](#purpose)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Multi-Environment Setup](#multi-environment-setup)
- [Technologies](#technologies)
- [How to Run](#how-to-run)
- [Terraform Commands](#terraform-commands)
- [Credits](#credits)

---

## 💼 Purpose

This project demonstrates core **Infrastructure as Code** principles using
Terraform and Docker — a key competency for the AZ-400 DevOps Engineer
Expert certification.

Rather than manually creating containers and networks through the Docker CLI,
all infrastructure is **declared in code**, versioned in Git, and reproducible
with a single command. The same codebase provisions three identical but
isolated environments — dev, staging, and production — by simply switching
variable files.

| Concept | Implementation |
|---|---|
| **Infrastructure as Code** | All infrastructure defined in `.tf` files |
| **Multi-environment deployments** | `terraform.tfvars`, `staging.tfvars`, `production.tfvars` |
| **Declarative infrastructure** | Describe the desired state, Terraform figures out how |
| **State management** | Terraform tracks what exists vs what's defined |
| **Reverse proxy** | Nginx routes traffic to the API container |
| **Input validation** | Variables validated before any infrastructure is touched |

---

## 🏗️ Architecture
```
                    ┌─────────────────────────────────┐
                    │     Docker Network (isolated)    │
                    │                                  │
Internet ──────────▶│  Nginx (port 8080)               │
                    │      │                           │
                    │      ▼                           │
                    │  Iris Model API (port 8000)      │
                    │      │                           │
                    │      ▼                           │
                    │  Docker Volume (persistent data) │
                    └─────────────────────────────────┘
```

---

## 📁 Project Structure
```
Terraform-Docker-IaC/
├── main.tf                # Core infrastructure — network, containers, volumes
├── variables.tf           # Input variable definitions with validation
├── outputs.tf             # Values printed after successful apply
├── terraform.tfvars       # Dev environment values
├── staging.tfvars         # Staging environment values
├── production.tfvars      # Production environment values
├── nginx/
│   └── nginx.conf         # Nginx reverse proxy configuration
└── README.md
```

---

## 🌍 Multi-Environment Setup

The same Terraform code provisions three completely isolated environments
by switching variable files:

| Environment | API Port | Nginx Port | Command |
|---|---|---|---|
| **Development** | 8000 | 8080 | `terraform apply` |
| **Staging** | 8001 | 8081 | `terraform apply -var-file="staging.tfvars"` |
| **Production** | 80 | 443 | `terraform apply -var-file="production.tfvars"` |

Each environment gets its own:
- Isolated Docker network
- Named containers with environment prefix
- Persistent data volume
- Independent configuration

---

## 🛠️ Technologies

**Infrastructure as Code**

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![HCL](https://img.shields.io/badge/HCL-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)

**Containerization**

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-009639?style=for-the-badge&logo=nginx&logoColor=white)

**ML Model (provisioned infrastructure)**

![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Docker Hub](https://img.shields.io/badge/Docker%20Hub-2496ED?style=for-the-badge&logo=docker&logoColor=white)

| Category | Tools |
|---|---|
| **IaC** | Terraform, HCL |
| **Containers** | Docker, Docker Compose |
| **Reverse Proxy** | Nginx |
| **ML API** | FastAPI (lindiwe22/iris-model-api) |

---

## ⚙️ How to Run

### Prerequisites
- [Terraform](https://developer.hashicorp.com/terraform/install) installed
- [Docker](https://www.docker.com/get-started/) running locally

### Steps
```bash
# Clone the repo
git clone https://github.com/AZ400-DevOps-Portfolio/Terraform-Docker-IaC.git
cd Terraform-Docker-IaC

# Initialise Terraform — downloads the Docker provider
terraform init

# See what will be created — no changes yet
terraform plan

# Build the infrastructure
terraform apply

# Access the API
curl http://localhost:8000/health
curl http://localhost:8080/nginx-health

# Tear everything down
terraform destroy
```

---

## 📟 Terraform Commands

| Command | What it does |
|---|---|
| `terraform init` | Downloads providers, sets up backend |
| `terraform plan` | Shows what will change — safe to run anytime |
| `terraform apply` | Creates or updates infrastructure |
| `terraform apply -var-file="staging.tfvars"` | Applies staging environment |
| `terraform apply -var-file="production.tfvars"` | Applies production environment |
| `terraform destroy` | Removes all infrastructure |
| `terraform output` | Shows output values after apply |
| `terraform fmt` | Formats all `.tf` files consistently |
| `terraform validate` | Checks configuration for errors |

---

## 🙏 Credits

**Developed by Lindiwe Songelwa — Data Scientist | DevOps Engineer | Insight Creator**

| Platform | Link |
|---|---|
| 💼 LinkedIn | [Lindiwe S.](https://www.linkedin.com/in/lindiwe-songelwa) |
| 🌐 Portfolio | [Creative Portfolio](https://lindiwe-22.github.io/Portfolio-Website/) |
| 🏅 Credly | [Lindiwe Songelwa – Badges](https://www.credly.com/users/samnkelisiwe-lindiwe-songelwa) |
| 📧 Email | [sl.songelwa@hotmail.co.za](mailto:sl.songelwa@hotmail.co.za) |

---

*© 2026 Lindiwe Songelwa. All rights reserved.*