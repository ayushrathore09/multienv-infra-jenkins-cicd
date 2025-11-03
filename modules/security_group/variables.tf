variable "sg_name" {
  description = "sg for ec2"
  type = string
}

variable "sg_description" {
  description = "Security group description"
  type = string
}

variable "vpc_id" {
  description = "VPC ID for the security group"
  type        = string
}

variable "ingress_from_port" {
  description = "Ingress rule from port"
  type        = number
}

variable "ingress_to_port" {
  description = "Ingress rule to port"
  type        = number
}

variable "ingress_protocol" {
  description = "Ingress rule protocol"
  type        = string
}

variable "ingress_cidr_blocks" {
  description = "Ingress rule CIDR blocks"
  type        = list(string)
}

variable "egress_from_port" {
  description = "Egress rule from port"
  type        = number
}

variable "egress_to_port" {
  description = "Egress rule to port"
  type        = number
}

variable "egress_protocol" {
  description = "Egress rule protocol"
  type        = string
}

variable "egress_cidr_blocks" {
  description = "Egress rule CIDR blocks"
  type        = list(string)
}

variable "environment" {
  description = "Environment tag for the security group"
  type = string
}