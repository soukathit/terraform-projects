# resource "azurerm_resource_group" "example" {
#     name = local.rg_name[terraform.workspace]
#     location = local.location[terraform.workspace]
# }

# resource "azurerm_virtual_network" "example" {
#   name                = local.vnet-name[terraform.workspace]
#   address_space       = ["10.0.0.0/16"]
#   location            = azurerm_resource_group.example.location
#   resource_group_name = azurerm_resource_group.example.name
# }


# resource "azurerm_public_ip" "example" {
#   name                = local.public-ip[terraform.workspace]
#   resource_group_name = azurerm_resource_group.example.name
#   location            = azurerm_resource_group.example.location
#   allocation_method   = "Static"

#   tags = {
#     environment = "Production"
#   }
# }