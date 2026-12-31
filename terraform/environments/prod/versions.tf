terraform {
  required_version = ">= 1.10"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }

  # The remote state backend is added when the Azure account exists
}

provider "azurerm" {
  resource_providers_to_register = ["Microsoft.Network", "Microsoft.Compute"]

  features {}
}
