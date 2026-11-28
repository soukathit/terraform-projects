# resource "aws_vpc" "soukath-vpc1"{
#     cidr_block = "10.0.0.0/16"
# }

# resource "aws_subnet" "soukath-vpc1-subnet1" {
#   vpc_id = aws_vpc.soukath-vpc1.id
#   cidr_block = "10.0.1.0/24"
#   tags = {
#     Name = "soukath-vpc1"
#   }
# }

# resource "aws_security_group" "soukath-security-group-1" {
#   name        = "allow_tls"
#   description = "Allow TLS inbound traffic and all outbound traffic"
#   vpc_id      = aws_vpc.soukath-vpc1.id

#   tags = {
#     Name = "soukath-sg-allow_tls"
#   }
# }

# resource "aws_instance" "soukath_ec2_2" {
#   ami           = "ami-096ef200a877f36af"
#   instance_type = "t2.micro"
#   subnet_id = aws_subnet.soukath-vpc1-subnet1.id
#   vpc_security_group_ids = [aws_security_group.soukath-security-group-1.id]
#   tags = {
#     Name = "Soukath EC2 Instance - 2"
#   }
# }
