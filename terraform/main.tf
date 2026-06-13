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

# Azure DevOps Service Connection -> Push Images to ACR

resource "azurerm_role_assignment" "acr_push" {
principal_id         = "13f620ad-e6bc-42c2-b2f8-cf37d3d81b0d"
role_definition_name = "AcrPush"
scope                = module.acr.acr_id
}

# AKS -> Pull Images from ACR

resource "azurerm_role_assignment" "acr_pull" {
principal_id         = module.aks.kubelet_object_id
role_definition_name = "AcrPull"
scope                = module.acr.acr_id
}
