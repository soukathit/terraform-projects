# variable "aws_instance_details" {
#     type = tuple([ string,string , number, bool])
#     default = [ "ami-096ef200a877f36af", "t2.micro", 2, true ]
# }

# resource "aws_instance" "aws-ins1" {
#     count = var.aws_instance_details[2]
#     ami = var.aws_instance_details[0]
#     instance_type = var.aws_instance_details[1]
#     monitoring = var.aws_instance_details[3]
#     tags = {
#       Name = "aws-ins-${count.index}"
#     }
# }



