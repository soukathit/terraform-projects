# variable "rg_details2" {
#     type = map(any)
#     default = {
#       dev = "eastus"
#       qa = "westus"
#       test = "centralindia"
#       prod = "eastus2"
#     }

# }

# resource "azurerm_resource_group" "rg_details2_info" {
#     for_each = var.rg_details2
#     name = each.key
#     location = each.value
  
# }