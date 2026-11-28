# data "azurerm_public_ip" "d-rg-pubip" {
#   name = "rg100pubip"
#   resource_group_name = "rg100"
# }

# resource "azurerm_virtual_network" "rg100-vnet-1" {
#     name = "rg100-vnet-1"
#     address_space = ["10.0.0.0/16"]
#     location = "eastus"
#     resource_group_name = "rg100"
# }

# resource "azurerm_subnet" "rg100-vnet-sub-1" {
#     name = "internal"
#     resource_group_name = "rg100"
#     virtual_network_name = azurerm_virtual_network.rg100-vnet-1.name
#     address_prefixes = ["10.0.1.0/24"] 
# }

# resource "azurerm_network_interface" "rg100-nic-1" {
#     name = "rg100-nic-1"
#     resource_group_name = "rg100"
#     location = "eastus"
#     ip_configuration {
#       name = "internal"
#       subnet_id = azurerm_subnet.rg100-vnet-sub-1.id
#       private_ip_address_allocation = "Dynamic"
#       public_ip_address_id = data.azurerm_public_ip.d-rg-pubip.id
#     }
  
# }