# variable "aws_vpc_info" {
#    type = map(object({
#     name = string
#     cidr = string
#    }))
#    default = {
#      "subnet-a-1" = {
#         name = "subnet-a-1"
#         cidr = "10.10.1.0/24"
#      }
#      "subnet-a-2" = {
#         name = "subnet-a-2"
#         cidr = "10.10.2.0/24"        
#      }
#      "subnet-a-3" = {
#         name = "subnet-a-3"
#         cidr = "10.10.3.0/24"        
#      }     
#    }
# }

# resource "aws_vpc" "sh-vpc-1" {
#         cidr_block = "10.10.0.0/16"
#     enable_dns_hostnames = true
#     enable_dns_support = true

#     tags = {
#         Name = "sh-vpc-1"
#     }
  
# }

# resource "aws_subnet" "vpc-subnets-1" {
#     for_each = var.aws_vpc_info
#     cidr_block = each.value.cidr
#     vpc_id = aws_vpc.sh-vpc-1.id
#     tags = {
#         Name = each.value.name
#     }
      
# }