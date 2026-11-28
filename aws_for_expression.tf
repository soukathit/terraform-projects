# variable "rg_details" {
#     type = map
#     default = {
#         dev1 = "eastus"
#         prod1 = "westus"
#         test1 = "centralindia"
#         stage1 = "westus2"
#     } 
# }


# output "rg-details-info" {

#    value = [for k, v in var.rg_details: "${k} is ${v}"] 
  
# }