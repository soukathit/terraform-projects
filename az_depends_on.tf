# variable "rg_details" {
#     type = map(string)
#     default = {
#       "name1" = "rg01"
#       "location1" = "eastus"
#       "name2" = "rg02"
#       "location2" = "westus"    
#       }
# }

# resource "azurerm_resource_group" "rg-01" {
#   name = var.rg_details.name1
#   location = var.rg_details.location1
# }

# resource "azurerm_resource_group" "rg-02" {
#   name = var.rg_details.name2
#   location = var.rg_details.location2
#   depends_on = [ azurerm_resource_group.rg-01 ]
# }