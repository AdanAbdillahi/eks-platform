output "vpc_id" {
  description = "ID of the dev VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs, keyed by AZ"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs, keyed by AZ"
  value       = module.vpc.private_subnet_ids
}

output "cluster_name" {
  description = "Name of the EKS cluster"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "URL of the cluster's Kubernetes API server"
  value       = module.eks.cluster_endpoint
}

output "lb_controller_role_arn" {
  description = "Pod Identity role ARN for the AWS Load Balancer Controller"
  value       = module.lb_controller_pod_identity.role_arn
}

output "external_dns_role_arn" {
  description = "Pod Identity role ARN for ExternalDNS"
  value       = module.external_dns_pod_identity.role_arn
}

output "cert_manager_role_arn" {
  description = "Pod Identity role ARN for cert-manager"
  value       = module.cert_manager_pod_identity.role_arn
}
