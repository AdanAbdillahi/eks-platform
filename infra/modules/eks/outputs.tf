output "cluster_name" {
  description = "Name of the EKS cluster"
  value       = aws_eks_cluster.this.name
}

output "cluster_endpoint" {
  description = "URL of the cluster's Kubernetes API server"
  value       = aws_eks_cluster.this.endpoint
}

output "node_role_arn" {
  description = "ARN of the IAM role used by worker nodes"
  value       = aws_iam_role.node.arn
}

output "oidc_provider_arn" {
  description = "ARN of the cluster's IAM OIDC provider, used as the Federated principal in IRSA trust policies"
  value       = aws_iam_openid_connect_provider.eks.arn
}

output "oidc_issuer_url" {
  description = "Cluster OIDC issuer without https://, used in IRSA trust policy condition keys"
  value       = replace(aws_eks_cluster.this.identity[0].oidc[0].issuer, "https://", "")
}