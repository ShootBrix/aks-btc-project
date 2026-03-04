# Dmitri Gordienko 04/02/2026

# This file defines the providers and Terraform configuration for managing Azure resources, 
# specifically for an Azure Kubernetes Service (AKS) cluster.

terraform {
  
  required_version = ">= 1.5.0" 
  
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  
}

provider "azurerm" {
  features {}
}
