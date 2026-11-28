# variable "rg_details" {
#     description = "Enter Resource Detaisl"
#     type = map(any)
#     default = {
#         name = "rgcount1"
#         location = "eastus"
#     }
# }

# resource "azurerm_resource_group" "rgcount1" {
#         name = var.rg_details.name
#         location = var.rg_details.location
# }

# resource "azurerm_public_ip" "rgcount-pub-ip" {
#     name = "rg-pubip${count.index}"
#     resource_group_name = azurerm_resource_group.rgcount1.name
#     location = azurerm_resource_group.rgcount1.location
#     allocation_method = "Static"
#     count = 3
# }

# output "ip_address_details" {
#     value = azurerm_public_ip.rgcount-pub-ip[*].ip_address
# }