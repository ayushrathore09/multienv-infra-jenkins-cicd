resource "aws_instance" "ec2_instance" {
    ami = var.ami_id
    instance_type = var.instance_type
    key_name               = var.key_name
    vpc_security_group_ids = var.vpc_security_group_ids
    tags = {
      Name = var.name
      Environment = var.environment
    }
  
}