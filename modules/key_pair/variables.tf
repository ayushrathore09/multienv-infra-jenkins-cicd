variable "key_name" {
  description = "key pair for ec2"
  type = string
}

variable "public_key_path" {
  description = "path to the public key file"
  type = string
}

variable "environment" {
  description = "Environment tag for the key pair"
  type = string
}