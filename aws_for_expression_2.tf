# variable "rg_list_info" {
#     type = list(string)
#     default = [ "rg1", "rg2", "rg3", "rg4" ]  
# }

# output "new" {
#     value = [for key in var.rg_list_info: upper(key)]
  
# }