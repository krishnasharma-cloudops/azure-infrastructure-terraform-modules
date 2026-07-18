terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.80.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "devrg"
    storage_account_name = "devsts9368"
    container_name       = "devcont1"
    key                  = "krishna.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}