terraform {
  required_version = ">= 0.12"
  required_providers {
    azure = {
      source = "hashicorp/azurerm"
    }
  }
}

provider "azure" {
  features {}
  subscription_id = var.subscription
}
