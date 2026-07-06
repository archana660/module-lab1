module "resoure-creation" {
  source = "../../modules/azurerm_resource_grp"
  c_rg = var.p_rg
}
module "vnet-creation" {
    source = "../../modules/azurerm_vnet"
    c_vnet = var.p_vnet
    depends_on = [ module.resoure-creation ]
  
}
module "subnet_creation" {
  source = "../../modules/azurerm_subnet"
  c_subnet = var.p_subnet
  depends_on = [ module.vnet-creation, module.vnet-creation ]
}