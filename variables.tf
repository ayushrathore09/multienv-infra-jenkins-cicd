variable "key_name" {
  description = "Name of the SSH key pair"
  type        = string
}

variable "security_group" {
  description = "name of sg"
  type = string
}

variable "ingress_from_port" {
  description = "port value for SSH ingress"
  type        = number
}

variable "ingress_to_port" {
  description = "port value for SSH ingress"
  type        = number
}

variable "ingress_protocol" {
    description = "value"
    type = string
}

variable "ingress_cidr_blocks" {
  description = "value"
  type = list(string)
}
variable "egress_from_port" {
  description = "value"
  type = number
}
variable "egress_to_port" {
  description = "value"
  type = number
}

variable "egress_protocol" {
   description = "value"
   type = string
}

variable "egress_cidr_blocks" {
  description = "value"
  type = list(string)
}

variable "server_name" {
  description = "Name of the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "value"
  type = string
}

variable "instance_ami_id" {
  description = "value"
  type = string
}