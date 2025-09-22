
## Resource group
resource "azurerm_resource_group" "app_service_rg" {
  name     = var.resource_group_name
  location = var.location
  tags = {
    environment = "production"
    project     = "timer-web-app"
  }
}


// Virtual network and subnet

resource "azurerm_virtual_network" "Main_VNET" {
  name = var.Vnet_name
  resource_group_name = azurerm_resource_group.app_service_rg.name
  location = var.location

  address_space = var.VNET_IP

  
}


