# variable "public_ip_name" {
#     description = "Enter Public IP Details"
#     type = list
#     default = ["dev-ip","qa-ip","prod-ip","test-ip"]
  
# }
# variable "rg_details" {
#     description = "Enter Resource Group Details"
#     type = list
#     default = ["myrg-listip","eastus"]
  
# }

# resource "azurerm_resource_group" "sh_rg_111" {
#     name = var.rg_details[0]
#     location = var.rg_details[1]
  
# }

# resource "azurerm_public_ip" "public-ip-lists" {
#     resource_group_name = azurerm_resource_group.sh_rg_111.name
#     count = length(var.public_ip_name)
#     name = var.public_ip_name[count.index]
#     location = azurerm_resource_group.sh_rg_111.location
#     allocation_method = "Static"
  
# }