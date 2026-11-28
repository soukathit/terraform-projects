# variable "rg_details" {
#     description = "Enter Resource Group Details"
#     type = map(string)
#     default ={
#         "name1" = "rgname1"
#         "location1" = "westus"
#         "name2" = "rgname2"
#         "location2" = "eastus"
#     }
  
# }


# resource "azurerm_resource_group" "sh_rg_113" {
#     name = var.rg_details.name1
#     location = var.rg_details.location1
  
# }

# resource "azurerm_resource_group" "sh_rg_114" {
#     name = var.rg_details.name2
#     location = var.rg_details.location2
  
# }