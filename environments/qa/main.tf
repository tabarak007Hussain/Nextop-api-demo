module "resource_group" {
  source = "../../module/azurerm_resource_group"

  rg = var.rg
}

module "virtual_network" {
  source = "../../module/azurerm_virtual_network"

  vnet = var.vnet

  depends_on = [module.resource_group]
}

module "subnet" {
  source = "../../module/azurerm_subnet"

  subnet = var.subnet

  depends_on = [module.virtual_network]
}

module "virtual_machine" {
  source = "../../module/azurerm_virtual_machine"

  vm = var.vm

  depends_on = [module.subnet]
}