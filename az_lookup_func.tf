# variable "rg-info-lk-1" {
#     type = map(string)
#     default = {
#           "name1" = "rg-info-lk-1"
#           "location1" = "eastus"
#           "name2" = "rg-info-lk-2"
#     }
# }

# resource "azurerm_resource_group" "sh-rg-details-1" {
#   name = lookup(var.rg-info-lk-1,"name1","rg1")
#   location = lookup(var.rg-info-lk-1,"location1","centralindia")
# }

# resource "azurerm_resource_group" "sh-rg-details-2" {
#   name = lookup(var.rg-info-lk-1,"name2","rg2")
#   location = try(lookup(var.rg-info-lk-1,"location","centralindia"))
# }