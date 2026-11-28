# variable "rg_details" {
#     description = "Enter Resource Detaisl"
#     type = tuple([ string,string,number,bool ])
#     default = ["rg-tuple1","eastus",3,true]
# }

# resource "azurerm_resource_group" "rgcount1" {
#         name = var.rg_details[0]
#         location = var.rg_details[1]
# }

# resource "azurerm_public_ip" "rgcount-pub-ip" {
#     name = "rg-pubip${count.index}"
#     resource_group_name = azurerm_resource_group.rgcount1.name
#     location = azurerm_resource_group.rgcount1.location
#     allocation_method = "Static"
#     count = var.rg_details[2]
# }

# output "ip_address_details" {
#     value = azurerm_public_ip.rgcount-pub-ip[*].ip_address
# }