terraform {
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

resource "azurerm_resource_group" "aks_rg" {
  name     = "cst8918-w25-h09-rg"
  location = "Canada Central"
}

resource "azurerm_kubernetes_cluster" "app" {
  name                = "cst8918-w25-h09-aks"
  location            = azurerm_resource_group.aks_rg.location
  resource_group_name = azurerm_resource_group.aks_rg.name

  dns_prefix = "cst8918h09"

  kubernetes_version = "1.36.2"


  default_node_pool {
    name       = "systempool"
    vm_size    = "Standard_B2s_v2"
    node_count = 1
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    Assignment = "cst8918-w25-h09"
  }
}
