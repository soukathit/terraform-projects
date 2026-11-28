# resource "azurerm_resource_group" "example" {
#     name = "sh-rg"
#     location = "westus"  
# }

# resource "azurerm_network_security_group" "example" {
#     name = "sh-nsg"
#     resource_group_name = azurerm_resource_group.example.name
#     location = azurerm_resource_group.example.location
# }

# resource "azurerm_virtual_network" "example" {
#     name = "sh-vnet"
#     resource_group_name = azurerm_resource_group.example.name
#     location = azurerm_resource_group.example.location
#     address_space = ["10.0.0.0/16"]


# subnet {
#     name = "subnet1"
#     address_prefixes = ["10.0.1.0/25"]
# }

# subnet {
#     name = "subnet2"
#     address_prefixes = ["10.0.2.0/25"]
#     security_group = azurerm_network_security_group.example.id
# }

# tags = {
#     environment = "Production"
# }
# }
# locals {
#   names = { for s in azurerm_virtual_network.example.subnet : s.name => upper(s.name)}
# }

# output "subnets" {
#     value = local.names
# }