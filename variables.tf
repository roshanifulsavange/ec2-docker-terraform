variable "aws_region" {
  default = "ap-south-1"
}

variable "key_name" {
  description = "Existing EC2 key pair name"
  default     = "newmumbai"
}

variable "my_ip" {
  description = "Your public IPv4 address with /32"
}