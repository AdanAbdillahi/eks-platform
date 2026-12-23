variable "name" {
  description = "Name for the IAM role and policy"
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster the pod identity association belongs to"
  type        = string
}

variable "namespace" {
  description = "Kubernetes namespace of the service account"
  type        = string
}

variable "service_account" {
  description = "Kubernetes service account that receives this role"
  type        = string
}

variable "policy_json" {
  description = "IAM policy document (JSON) to attach to the role"
  type        = string
}
