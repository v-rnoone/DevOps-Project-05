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



# AKS -> Pull Images from ACR

resource "azurerm_role_assignment" "acr_pull" {
principal_id         = module.aks.kubelet_object_id
role_definition_name = "AcrPull"
scope                = module.acr.acr_id
}
