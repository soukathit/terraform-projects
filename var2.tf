# variable "data" {
#   type = object({
#     name1 = number
#     name2 = string
#     name3 = string
#   })
#   default = {
#     name1 = 15
#     name2 = "Soukath"
#     name3 = "2026"
#   }
# }

# output "data_output" {
#   value = "name1= ${var.data.name1}, name2= ${var.data.name2} , name3= ${var.data.name3}" 
# }