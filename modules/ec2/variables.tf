variable "ami_id" {
    description = "ami id of instance"
    type = string
}

variable "instance_type" {
    description = "instance type of ec2"
    type = string
}

variable "key_name" {
    description = "key pair name"
    type = string
}

variable "vpc_security_group_ids" {
    description = "security group ids"
    type = list(string)
}

variable "name" {
    description = "Name tag for the instance"
    type = string
}

variable "environment" {
    description = "Environment tag for the instance"
    type = string
}