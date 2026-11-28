# variable "env-details" {
#     description = "Please type the  env details - dev/prod"  
# }

# resource "azurerm_resource_group" "rg-1" {
#     name = "rg-1"
#     location = "West europe"
# }

# resource "azurerm_storage_account" "rg-storage-5" {
#     name = "soukath1"
#     resource_group_name = azurerm_resource_group.rg-1.name
#     location = azurerm_resource_group.rg-1.location
#     account_tier = "Standard"
#     account_replication_type = var.env-details == "dev" ? "LRS" : "GRS"
      
# }