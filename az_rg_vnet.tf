# resource "azurerm_resource_group" "terra-rg"{
#     name = "terra-rg"
#     location = "eastus"
# }

# resource "azurerm_virtual_network" "terra-vnet" {
#   name = "terra-vnet"
#   resource_group_name = azurerm_resource_group.terra-rg.name
#   location = azurerm_resource_group.terra-rg.location
#   address_space       = ["10.0.0.0/16"]
# }

# resource "azurerm_subnet" "terra-subnet" {
#   name = "terra-subnet"
#   resource_group_name = azurerm_resource_group.terra-rg.name
#   virtual_network_name = azurerm_virtual_network.terra-vnet.name
#   address_prefixes = [ "10.0.1.0/24" ]
# }