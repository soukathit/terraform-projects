# variable "rg_element-details" {
#   type = list(string)
#   default = [ "rg-el-1","rg-el-2","rg-el-3","rg-el-4" ]
# }

# resource "azurerm_resource_group" "rg_details_1" {
#   name = element(var.rg_element-details,0)
#   location = "westus"
# }

# resource "azurerm_resource_group" "rg_details_2" {
#   name = element(var.rg_element-details,1)
#   location = "westus"
# }

# resource "azurerm_resource_group" "rg_details_3" {
#   name = element(var.rg_element-details,2)
#   location = "westus2"
# }

# resource "azurerm_resource_group" "rg_details_4" {
#   name = element(var.rg_element-details,3)
#   location = "eastus"
# }