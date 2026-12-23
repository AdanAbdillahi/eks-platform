name                = "eks-platform-dev"
vpc_cidr            = "10.1.0.0/16"
nat_gateway_az      = "eu-west-2a"
cluster_name        = "eks-platform-dev"
kubernetes_version  = "1.37"
public_access_cidrs = ["103.7.205.198/32"]
hosted_zone_name    = "adanabdillahi.com"
domain              = "eks.adanabdillahi.com"

public_subnets = {
  "eu-west-2a" = "10.1.96.0/24"
  "eu-west-2b" = "10.1.97.0/24"
  "eu-west-2c" = "10.1.98.0/24"
}

private_subnets = {
  "eu-west-2a" = "10.1.0.0/19"
  "eu-west-2b" = "10.1.32.0/19"
  "eu-west-2c" = "10.1.64.0/19"
}


