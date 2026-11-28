# variable "rg_details" {
#     type = list(string)
#     default = ["dev2","test2","qa2","prod2"] 
# }

# resource "azurerm_resource_group" "rg-foreach-1" {
#     for_each = toset(var.rg_details)
#     name = each.key
#     location = "eastus"
# }