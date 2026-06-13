output "resource_group_name" {
  value = module.rg.rg_name
}

output "acr_name" {
  value = module.acr.acr_name
}

output "acr_login_server" {
  value = module.acr.acr_login_server
}

output "aks_name" {
  value = "${var.project}-aks"
}