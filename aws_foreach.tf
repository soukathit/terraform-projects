# variable "rg_details" {
#     type = map
#     default = {
#         dev1 = "eastus"
#         prod1 = "westus"
#         test1 = "centralindia"
#         stage1 = "westus2"
#     } 
# }

# resource "azurerm_resource_group" "rg-foreach-1" {
#     for_each = var.rg_details
#     name = each.key
#     location = each.value
# }