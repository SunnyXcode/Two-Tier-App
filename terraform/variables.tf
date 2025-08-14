variable "aws_region" {
default = "eu-north-1"
}

variable "instance_type" {
default = "t3.micro"
}

variable "ami_id" {
  default = "ami-042b4708b1d05f512"
}

variable "key_name" {
  default = "dev-key"
}

variable "private_key_path" {
  default = "./dev-key.pem"
}

