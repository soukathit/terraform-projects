# resource "azurerm_resource_group" "example" {
#   name     = "linuxrg"
#   location = "westus"
# }
 
# resource "azurerm_virtual_network" "example" {
#   name                = "example-network"
#   address_space       = ["10.0.0.0/16"]
#   location            = azurerm_resource_group.example.location
#   resource_group_name = azurerm_resource_group.example.name
# }
 
# resource "azurerm_subnet" "example" {
#   name                 = "internal"
#   resource_group_name  = azurerm_resource_group.example.name
#   virtual_network_name = azurerm_virtual_network.example.name
#   address_prefixes     = ["10.0.2.0/24"]
# }
 
# resource "azurerm_public_ip" "example" {
#   name                = "acceptanceTestPublicIp1"
#   resource_group_name = azurerm_resource_group.example.name
#   location            = azurerm_resource_group.example.location
#   allocation_method   = "Static"
# }
 
# resource "azurerm_network_interface" "example" {
#   name                = "example-nic"
#   location            = azurerm_resource_group.example.location
#   resource_group_name = azurerm_resource_group.example.name
 
#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = azurerm_subnet.example.id
#     private_ip_address_allocation = "Dynamic"
#     public_ip_address_id = azurerm_public_ip.example.id
#   }
# }
 
# resource "azurerm_linux_virtual_machine" "example" {
#   name                = "linuxvm"
#   resource_group_name = azurerm_resource_group.example.name
#   location            = azurerm_resource_group.example.location
#   size                = "Standard_F2"
#   admin_username      = "azureadmin"
#   admin_password = "Pa$$w0rd@123"
#   disable_password_authentication = false
#   network_interface_ids = [
#     azurerm_network_interface.example.id,
#   ]
 
#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }
 
#   source_image_reference {
#     publisher = "Canonical"
#     offer     = "UbuntuServer"
#     sku       = "16.04-LTS"
#     version   = "latest"
#   }

# provisioner "remote-exec" {
#     on_failure = continue      #Optional (Tainted if failed)
#    inline = [
# "sudo apt-get update -y",
# "sudo apt-get install nginx -y",
# "sudo systemctl start nginx"               #Optional (Try with multiple xxxx in name)
#    ]
#    connection {
#   type = "ssh"
#   user = self.admin_username
#   password = self.admin_password
#   host = self.public_ip_address
#   }
#  }
 
# provisioner "local-exec" {
#     when = destroy
#    command = "echo ${self.id} > vm-id.txt"
#  }
# }
 
#  resource "azurerm_network_security_group" "example" {
#   name                = "example-nsg"
#   location            = azurerm_resource_group.example.location
#   resource_group_name = azurerm_resource_group.example.name

#   security_rule {
#     name                       = "example-rdp"
#     priority                   = 100
#     direction                  = "Inbound"
#     access                     = "Allow"
#     protocol                   = "Tcp"
#     source_port_range          = "*"
#     destination_port_range     = "22"
#     source_address_prefix      = "*"
#     destination_address_prefix = "*"
#   }
#     tags = {
#     environment = "Production"
#   }
# }

# resource "azurerm_subnet_network_security_group_association" "example" {
#   subnet_id                 = azurerm_subnet.example.id
#   network_security_group_id = azurerm_network_security_group.example.id
# }
