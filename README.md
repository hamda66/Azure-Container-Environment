# Container App Environment on Azure

## Overview

This project provisions a complete Azure environment for running containerized web applications using Infrastructure as Code (IaC) with Terraform. It automates the deployment of resource groups, virtual networks, container registries, container instances, managed environments, and monitoring/logging resources.

## Aims

- **Automate** the setup of a secure, scalable, and production-ready container hosting environment on Azure.
- **Enable** developers to deploy Docker images seamlessly to Azure Container Instances and Azure Container Apps.
- **Integrate** monitoring and logging using Azure Log Analytics for operational visibility.
- **Promote** best practices for cloud-native deployments using Terraform.

## Objectives

- Provision an Azure Resource Group to organize all resources.
- Deploy a Virtual Network and subnet for secure networking.
- Create an Azure Container Registry for storing Docker images.
- Set up Azure Container Instances and Azure Container Apps for running web applications.
- Configure a managed environment for container apps with integrated logging.
- Enable developers to push Docker images and deploy them with minimal manual steps.
- Provide a scalable and maintainable infrastructure for future growth.

## Usage

1. **Clone the repository** and review the [variables.tf](variables.tf) and [outputs.auto.tfvars](outputs.auto.tfvars) files to customize your deployment.
2. **Run Terraform commands**:
    ```sh
    terraform init
    terraform plan
    terraform apply
    ```
3. **Push Docker images** to the Azure Container Registry.
4. **Deploy containerized applications** using the provided infrastructure.

## Architecture

![Diagram](docker-Azure.png)

## Notes

- To change provider version after provisioning, use:
  ```
  terraform init -upgrade
  ```

## License