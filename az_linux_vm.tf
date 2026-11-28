# resource "azurerm_resource_group" "linux" {
#   name     = "rg11"
#   location = "eastus2"
# }

# resource "azurerm_virtual_network" "linux" {
#   name                = "rg-vnet-11"
#   location            = azurerm_resource_group.linux.location
#   resource_group_name = azurerm_resource_group.linux.name
#   address_space       = ["10.0.0.0/16"]

#   tags = {
#     environment = "Production"
#   }
# }

# resource "azurerm_subnet" "linux" {
#   name                 = "rg-subnet-11"
#   resource_group_name  = azurerm_resource_group.linux.name
#   virtual_network_name = azurerm_virtual_network.linux.name
#   address_prefixes     = ["10.0.3.0/24"]
# }

# resource "azurerm_network_security_group" "linux" {
#   name                = "rg-nsg-11"
#   location            = azurerm_resource_group.linux.location
#   resource_group_name = azurerm_resource_group.linux.name

#   security_rule {
#     name                       = "SSH"
#     priority                   = 100
#     direction                  = "Inbound"
#     access                     = "Allow"
#     protocol                   = "Tcp"
#     source_port_range          = "*"
#     destination_port_range     = "22"
#     source_address_prefix      = "*"
#     destination_address_prefix = "*"
#   }

#     security_rule {
#     name                       = "Web-Service"
#     priority                   = 101
#     direction                  = "Inbound"
#     access                     = "Allow"
#     protocol                   = "Tcp"
#     source_port_range          = "*"
#     destination_port_range     = "80"
#     source_address_prefix      = "*"
#     destination_address_prefix = "*"
#   }

#   tags = {
#     environment = "Production"
#   }
# }

# resource "azurerm_public_ip" "linux" {
#   name                = "rg-publicip-11"
#   resource_group_name = azurerm_resource_group.linux.name
#   location            = azurerm_resource_group.linux.location
#   allocation_method   = "Static"

#   tags = {
#     environment = "Production"
#   }
# }

# resource "azurerm_network_interface" "linux" {
#   name                = "rg-nic-11"
#   location            = azurerm_resource_group.linux.location
#   resource_group_name = azurerm_resource_group.linux.name

#   ip_configuration {
#     name                          = "linuxconfiguration11"
#     subnet_id                     = azurerm_subnet.linux.id
#     private_ip_address_allocation = "Dynamic"
#     public_ip_address_id = azurerm_public_ip.linux.id
#   }
# }

# resource "azurerm_network_interface_security_group_association" "linux" {
#   network_interface_id      = azurerm_network_interface.linux.id
#   network_security_group_id = azurerm_network_security_group.linux.id
# }

# resource "azurerm_virtual_machine" "linux" {
#   name                  = "rg-linux-vm-11"
#   location              = azurerm_resource_group.linux.location
#   resource_group_name   = azurerm_resource_group.linux.name
#   network_interface_ids = [azurerm_network_interface.linux.id]
#   vm_size               = "Standard_F2"

#   # Uncomment this line to delete the OS disk automatically when deleting the VM
#   # delete_os_disk_on_termination = true

#   # Uncomment this line to delete the data disks automatically when deleting the VM
#   # delete_data_disks_on_termination = true

#   storage_image_reference {
#     publisher = "Canonical"
#     offer     = "0001-com-ubuntu-server-jammy"
#     sku       = "22_04-lts"
#     version   = "latest"
#   }
#   storage_os_disk {
#     name              = "myosdisk1"
#     caching           = "ReadWrite"
#     create_option     = "FromImage"
#     managed_disk_type = "Standard_LRS"
#   }
#   os_profile {
#     computer_name  = "hostname"
#     admin_username = "student"
#     admin_password = "Pa$$w0rd1234!"
#   }
#   os_profile_linux_config {
#     disable_password_authentication = false
#   }
#   tags = {
#     environment = "staging"
#   }
# }