resource "azurerm_container_registry" "acr" {
  name                = "${var.project}acr1345"
  location            = var.location
  resource_group_name = var.rg_name
  sku                 = "Basic"
  admin_enabled       = true
}