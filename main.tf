# Dmitri Gordienko 04/02/2026

#This file defines the infrastructure for an Azure Kubernetes Service (AKS) cluster using Terraform. 
#It creates a resource group and an AKS cluster with specific configurations, including enabling Azure CNI for network policies.

# Create a Resource Group (a logical container for your Azure resources)
resource "azurerm_resource_group" "rg" {
  name     = "aks-prod-rg"
  location = "israelcentral" 
}

# Create the AKS Cluster
resource "azurerm_kubernetes_cluster" "aks" {
  name                = "production-aks"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "prod-k8s"

  # This defines the virtual machines that will run your containers
  default_node_pool {
    name       = "systempool"
    node_count = 2
    vm_size    = "Standard_D2s_v3"
  }

  # Gives the cluster an identity to interact with other Azure services
  identity {
    type = "SystemAssigned"
  }

  # CRITICAL: This enables Azure CNI, which is required for Kubernetes Network Policies
  network_profile {
    network_plugin = "azure"
    network_policy = "azure" 
  }

  role_based_access_control_enabled = true
}