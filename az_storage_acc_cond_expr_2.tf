# variable "env-details" {
#     description = "Please type the  env details - dev/prod"  
# }

# resource "azurerm_resource_group" "rg-1" {
#     name = "rg-1"
#     location = "centralindia"
# }

# resource "azurerm_storage_account" "rg-storage-dev" {
#     name = "soukathdev1"
#     resource_group_name = azurerm_resource_group.rg-1.name
#     location = azurerm_resource_group.rg-1.location
#     account_tier = "Standard"
#     account_replication_type = "LRS"
#     count = var.env-details == "dev" ? 1 : 0      
# }

# resource "azurerm_storage_account" "rg-storage-prod" {
#     name = "soukathprod1"
#     resource_group_name = azurerm_resource_group.rg-1.name
#     location = azurerm_resource_group.rg-1.location
#     account_tier = "Standard"
#     account_replication_type = "GRS"
#     count = var.env-details == "prod" ? 1 : 0      
# }