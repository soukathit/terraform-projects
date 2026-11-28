# resource "azurerm_resource_group" "rg1" {
#     name = "test-rg10"
#     location = "eastus"
  
# }

# resource "azurerm_resource_group" "rg2" {
#     name = "test-rg11"
#     location = "westus"
  
# }

# resource "azurerm_public_ip" "ip-1" {
#     name = "publicip-1"
#     location = azurerm_resource_group.rg1.location
#     resource_group_name = azurerm_resource_group.rg1.name
#     allocation_method = "Static"
# }

# resource "azurerm_public_ip" "ip-2" {
#     name = "publicip-2"
#     location = azurerm_resource_group.rg2.location
#     resource_group_name = azurerm_resource_group.rg2.name
#     allocation_method = "Static"
  
# }