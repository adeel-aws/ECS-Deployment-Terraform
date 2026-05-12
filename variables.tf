variable "aws_region" {
  type    = string
  default = "us-east-1"
}

# ---------------- PROJECT ---------------- #

variable "project_name" {
  type    = string
  default = "http-echo"
}

variable "environment" {
  type    = string
  default = "dev"
}

# ---------------- VPC ---------------- #

variable "vpc_name" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "vpc_public_subnets" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "azs" {
  type = list(string)
}

variable "enable_nat_gateway" {
  type = bool
}

variable "create_ec2_sg" {
  type = bool
}

variable "create_eip" {
  type = bool
}

variable "ec2_ingress_rules" {
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

# ---------------- ECS ---------------- #

variable "container_name" {
  type    = string
  default = "http-echo"
}

variable "container_image" {
  type    = string
  default = "nginx"
}

variable "container_port" {
  type    = number
  default = 8888
}

variable "cpu" {
  type = number
  default = 256
}
variable "memory" {
  type = number
  default = 512
}