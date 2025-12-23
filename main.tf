resource "azurerm_resource_group" "lab" {
  name     = "rg-terraform-learning-001"
  location = "centralindia"

  tags = {
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}
