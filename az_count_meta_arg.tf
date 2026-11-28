# variable "rg_info1" {
#     type = list
#     default = ["rg1","centralindia",3,true]
# }

# resource "azurerm_resource_group" "reg_details1" {
#   name = var.rg_info1[0]
#   location = var.rg_info1[1]
# }

# resource "azurerm_public_ip" "rg-pubip-1" {
#   count = var.rg_info1[2]
#   name = "publ-ip-rg-${count.index}"
#   resource_group_name = azurerm_resource_group.reg_details1.name
#   allocation_method = "Static"
#   location = azurerm_resource_group.reg_details1.location
# }