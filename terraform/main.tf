module "rg" {
  source   = "./modules/rg"
  project  = var.project
  location = var.location
}

module "vnet" {
  source   = "./modules/vnet"
  project  = var.project
  location = var.location
  rg_name  = module.rg.rg_name
}

module "acr" {
  source   = "./modules/acr"
  project  = var.project
  location = var.location
  rg_name  = module.rg.rg_name
}

module "aks" {
  source   = "./modules/aks"
  project  = var.project
  location = var.location
  rg_name  = module.rg.rg_name
}

resource "azurerm_role_assignment" "terraform_sp1" {
  principal_id         = "b5eeb3f6-5df8-4ae4-b353-d93058d4907c"
  role_definition_name = "User Access Administrator"
  scope                = module.rg.rg_id  # scope to RG, not whole subscription
}

resource "azurerm_role_assignment" "acrPush" {
  principal_id         = "13f620ad-e6bc-42c2-b2f8-cf37d3d81b0d"  # verify this is correct
  role_definition_name = "AcrPush"
  scope                = module.acr.acr_id  # scope to ACR specifically
}

resource "azurerm_role_assignment" "acr_pull" {
  principal_id         = module.aks.kubelet_object_id
  role_definition_name = "AcrPull"
  scope                = module.acr.acr_id

  depends_on = [azurerm_role_assignment.terraform_sp1]  # fixed reference
}
