# variable "rg-details2" {
#     type = list(string)
#     default = [ "rg100","eastus" ]
  
# }

# resource "azurerm_resource_group" "rg100" {
#     name = var.rg-details2[0]
#     location = var.rg-details2[1]
# }

# resource "azurerm_public_ip" "rg100-pubip" {
#   name = "rg100pubip"
#   resource_group_name = azurerm_resource_group.rg100.name
#   allocation_method = "Static"
#   location = azurerm_resource_group.rg100.location
# }