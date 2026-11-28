# variable "rg_details" {
#     description = "Enter Resource Group Details"
#     type = list
#     default = ["myrg3","eastus","myrg4","eastus"]
  
# }


# resource "azurerm_resource_group" "sh_rg_111" {
#     name = var.rg_details[0]
#     location = var.rg_details[1]
  
# }

# resource "azurerm_resource_group" "sh_rg_112" {
#     name = var.rg_details[2]
#     location = var.rg_details[3]
  
# }