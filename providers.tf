terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      # Using ~> 4.0 as it's the latest major version in 2025
      version = "~> 4.0"
    }
  }
}

# This is the block Terraform is complaining about
provider "azurerm" {
  features {} # This must be present (even empty)

  # Note: In version 4.x, subscription_id is often required here 
  # if not set via environment variables.
  # subscription_id = "your-azure-subscription-id"
}
