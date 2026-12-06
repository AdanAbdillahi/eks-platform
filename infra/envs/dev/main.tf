module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr        = var.vpc_cidr
  name            = var.name
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  nat_gateway_az  = var.nat_gateway_az
}

module "eks" {
  source              = "../../modules/eks"
  cluster_name        = var.cluster_name
  kubernetes_version  = var.kubernetes_version
  public_access_cidrs = var.public_access_cidrs
  subnet_ids          = values(module.vpc.private_subnet_ids)
}