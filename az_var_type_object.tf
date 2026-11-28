# variable "rg_details" {
#     type = object({
#       name =  string
#       location = string
#       ip_count = number
#     })
  
#   default = {
#     name = "sh-rg-145"
#     location = "westus"
#     ip_count = 3
#   }
# }

# resource "azurerm_resource_group" "rg-object-1" {
#     name = var.rg_details.name
#     location = var.rg_details.location
# }

# resource "azurerm_public_ip" "rg-object-publicip" {
#   count = var.rg_details.ip_count
#   name = "rg-object-ip-${count.index}"
#   allocation_method = "Static"
#   location = azurerm_resource_group.rg-object-1.location
#   resource_group_name = azurerm_resource_group.rg-object-1.name
# }