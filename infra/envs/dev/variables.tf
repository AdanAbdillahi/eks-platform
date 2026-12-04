variable "region" {
  description = "region resource is located" #
  type        = string
  default     = "eu-west-2"
}

variable "name" {
  description = "name tag of vpc"
  type        = string
}

variable "vpc_cidr" {
  description = "cidr range of vpc"
  type        = string
}

variable "public_subnets" {
  description = "Public subnets, keyed by availability zone -> CIDR block."
  type        = map(string)
}

variable "private_subnets" {
  description = "Private subnets, keyed by availability zone -> CIDR block."
  type        = map(string)
}

variable "nat_gateway_az" {
  description = "Availability zone of the public subnet the NAT Gateway sits in"
  type        = string
}

