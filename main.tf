// this is root module for terraform cicd project where we call child modules for ec2, keypair and security group

module "keypair"{
    source = "./modules/key_pair"
    key_name = var.key_name
    public_key_path = "mykey.pub"
    environment = terraform.workspace
}

data "aws_vpc" "default" {
    default = true
}

module "sg" {
    source = "./modules/security_group"
    environment = terraform.workspace
    sg_name = var.security_group
    sg_description = "Security group for ${terraform.workspace} environment"
    vpc_id = data.aws_vpc.default.id
    ingress_from_port = var.ingress_from_port
    ingress_to_port = var.ingress_to_port
    ingress_protocol = var.ingress_protocol
    ingress_cidr_blocks = var.ingress_cidr_blocks
    egress_from_port = var.egress_from_port
    egress_to_port = var.egress_to_port
    egress_protocol = var.egress_protocol
    egress_cidr_blocks = var.egress_cidr_blocks
}

module "ec2" {
    source = "./modules/ec2"
    name = var.server_name
    instance_type = var.instance_type
    ami_id = var.instance_ami_id // example AMI ID, replace with valid one
    key_name = module.keypair.key_name
    vpc_security_group_ids = [module.sg.ids]
    environment = terraform.workspace
}

