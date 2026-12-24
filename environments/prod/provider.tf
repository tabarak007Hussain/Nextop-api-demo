terraform {
  required_version = ">= 1.5.0"

  backend "azurerm" {
    resource_group_name  = "devrg"
    storage_account_name = "tabarak0112"
    container_name       = "hussain009"
    key                  = "prod.tfstate"
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
}

provider "azurerm" {
  features {}
}