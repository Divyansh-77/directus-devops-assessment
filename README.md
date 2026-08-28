# Directus Deployment — Terraform + GitLab CI/CD

[![Terraform](https://img.shields.io/badge/IaC-Terraform-623CE4?style=for-the-badge\&logo=terraform)](https://developer.hashicorp.com/terraform)
[![AWS](https://img.shields.io/badge/Cloud-AWS-232F3E?style=for-the-badge\&logo=amazonaws)](https://aws.amazon.com/)
[![GitLab](https://img.shields.io/badge/CI/CD-GitLab-FC6D26?style=for-the-badge\&logo=gitlab)](https://docs.gitlab.com/ee/ci/)
[![Docker](https://img.shields.io/badge/Containers-Docker-2496ED?style=for-the-badge\&logo=docker)](https://docs.docker.com/)
[![Directus](https://img.shields.io/badge/App-Directus-6644FF?style=for-the-badge)](https://directus.io/)

Pipeline-driven infrastructure provisioning and container deployment on AWS with **zero manual server interaction**.

---

## Architecture

```
Developer → GitLab CI → Terraform → AWS EC2 → Docker → Directus.
```

---

## What This Implements

* Infrastructure as Code with Terraform
* Automated EC2 provisioning (Ubuntu 22.04, Docker via user_data)
* TLS key pair generation for SSH
* Artifact-based transfer of server IP and private key
* Remote deployment using Docker Compose
* Runtime secrets injected from masked CI/CD variables
* Automated health checks
* Manual approval gates for apply and destroy

---

## Pipeline

```
Validate → Plan → Provision → Deploy → Test → Cleanup
```

**Execution model:**
Terraform is executed only within the pipeline to maintain a reproducible environment.

---

## Infrastructure

Terraform provisions:

* RSA 4096-bit private key
* AWS key pair
* Security group (22, 80, 8055)
* t2.micro Ubuntu instance
* Docker runtime

Connection details are exported as pipeline artifacts and consumed during deployment.

---

## Deployment Flow

1. Terraform applies infrastructure
2. Public IP and private key are extracted from outputs
3. Pipeline connects via SSH
4. `.env` generated dynamically
5. Containers started with Docker Compose
6. HTTP checks validate availability

No manual configuration is performed.

---

## Proof

Deployment screenshots are available under:

```
docs/screenshots/
```

Includes:

* Successful pipeline run
* Terraform apply output
* Automated deployment logs
* Running EC2 instance
* Live Directus dashboard

---

## Live Verification

Directus is reachable at:

```
http://54.174.225.157:8055/admin
```

The public IP is dynamically retrieved from Terraform outputs during the pipeline run.

Infrastructure remains active for reviewer validation.

---

## Repository Layout

```
terraform/              Infrastructure as Code
docker-compose.yml     Application services
.gitlab-ci.yml        CI/CD pipeline
docs/screenshots/     Deployment proof
```

---

## Cleanup

Infrastructure can be removed using the manual **terraform_destroy** pipeline job after review.

---

## Outcome

Automated, reproducible infrastructure and application deployment aligned with modern DevOps practices.
