# resource "azurerm_resource_group" "rgdetails-5" {
#     name = "rgzipmap1"
#     location = "westus"
# }

# resource "azurerm_public_ip" "rg-ips" {
#     name = "mypip-${count.index}"
#     resource_group_name = azurerm_resource_group.rgdetails-5.name
#     location = azurerm_resource_group.rgdetails-5.location
#     allocation_method = "Static"
#     count = 3 
# }

# output "ip_details" {
#     value = azurerm_public_ip.rg-ips[*].ip_address
  
# }

# output "ipname" {
#     value = azurerm_public_ip.rg-ips[*].name
# }

# output "ip-details-info" {

#     value = zipmap(azurerm_public_ip.rg-ips[*].name,azurerm_public_ip.rg-ips[*].ip_address)
# }