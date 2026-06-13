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

# Give Terraform SP ability to assign roles, scoped to just this RG
resource "azurerm_role_assignment" "terraform_sp1" {
  principal_id         = "b5eeb3f6-5df8-4ae4-b353-d93058d4907c"  # your terraform SP object id
  role_definition_name = "User Access Administrator"
  scope                = "/subscriptions/84512896-95a4-44e1-ad48-78bdc05d7cd4"

}

resource "azurerm_role_assignment" "acrPush" {
  principal_id = "13f620ad-e6bc-42c2-b2f8-cf37d3d81b0d"
  role_definition_name = "AcrPush"
  scope = "//subscriptions/84512896-95a4-44e1-ad48-78bdc05d7cd4"
}

# This now runs AFTER the SP has permission
resource "azurerm_role_assignment" "acr_pull" {
  principal_id         = module.aks.kubelet_identity
  role_definition_name = "AcrPull"
  scope                = module.acr.acr_id

  depends_on = [azurerm_role_assignment.terraform_sp_uaa]
}