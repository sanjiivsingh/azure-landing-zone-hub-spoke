resource "azurerm_resource_group" "hub" {
  name     = var.hub_resource_group_name
  location = var.location
  tags     = var.tags
}

resource "azurerm_resource_group" "spoke" {
  name     = var.spoke_resource_group_name
  location = var.location
  tags     = var.tags
}

module "hub" {
  source = "../../modules/hub_network"

  vnet_name           = var.hub_vnet_name
  location            = azurerm_resource_group.hub.location
  resource_group_name = azurerm_resource_group.hub.name
  address_space       = var.hub_address_space
  tags                = var.tags
}

module "spoke" {
  source = "../../modules/spoke_network"

  vnet_name           = var.spoke_vnet_name
  location            = azurerm_resource_group.spoke.location
  resource_group_name = azurerm_resource_group.spoke.name
  address_space       = var.spoke_address_space
  firewall_private_ip = module.hub.firewall_private_ip
  tags                = var.tags
}

module "peering" {
  source = "../../modules/peering"

  hub_vnet_name             = module.hub.vnet_name
  hub_vnet_id               = module.hub.vnet_id
  hub_resource_group_name   = azurerm_resource_group.hub.name
  spoke_vnet_name           = module.spoke.vnet_name
  spoke_vnet_id             = module.spoke.vnet_id
  spoke_resource_group_name = azurerm_resource_group.spoke.name
}
