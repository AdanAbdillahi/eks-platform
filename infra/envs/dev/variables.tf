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

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS control plane"
  type        = string
}

variable "public_access_cidrs" {
  description = "CIDRs allowed to reach the public API endpoint"
  type        = list(string)
}

variable "hosted_zone_name" {
  description = "Existing public Route 53 zone"
  type        = string
}

variable "domain" {
  description = "Subdomain the cluster serves (ExternalDNS and cert-manager are scoped to it)"
  type        = string
}

