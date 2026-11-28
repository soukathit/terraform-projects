# resource "azurerm_resource_group" "rg13" {
#     name = "rg13"
#     location = "eastus"
# }

# resource "azurerm_public_ip" "publicip-13" {
#   name = "publicip-13"
#   location = azurerm_resource_group.rg13.location
#   resource_group_name = azurerm_resource_group.rg13.name
#   allocation_method = "Static"

# }

# output "ip_address13" {
#   value = azurerm_public_ip.publicip-13.ip_address
# }


# output "id_13" {
#   value = azurerm_public_ip.publicip-13.id
#   sensitive  = true
# }