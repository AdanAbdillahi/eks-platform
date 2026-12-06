variable "cluster_name" {
  type        = string
  description = "name of cluster"
}

variable "kubernetes_version" {
  type        = string
  description = "version of kubernetes for eks control plane"
}

variable "subnet_ids" {
  type        = list(string)
  description = "private subnet id's for the cluster and nodes."
}

variable "public_access_cidrs" {
  type        = list(string)
  description = "CIDRs allowed to reach the public api endpoint"
}
