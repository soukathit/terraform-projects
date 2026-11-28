# variable "aws_instance_details" {
#     type = object({
#       ami_instance_type = string
#       ami_node_type = string
#       ami_node_count = number
#       ami_node_monitoring = bool
#     })

#     default = {
#         ami_instance_type = "ami-096ef200a877f36af" 
#         ami_node_type = "t2.micro"
#         ami_node_count = 2
#         ami_node_monitoring = true
#     }
# }

# resource "aws_instance" "aws-ins1" {
#     count = var.aws_instance_details.ami_node_count
#     ami = var.aws_instance_details.ami_instance_type
#     instance_type = var.aws_instance_details.ami_node_type
#     monitoring = var.aws_instance_details.ami_node_monitoring
#     tags = {
#       Name = "aws-ins-${count.index}"
#     }
# }



