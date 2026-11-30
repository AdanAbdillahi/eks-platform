variable "region" {
  description = "Region for AWS resources"
  type        = string
  default     = "eu-west-2"
}

variable "project_name" {
  description = "Project name used for resource naming and tags"
  type        = string
  default     = "eks-platform"
}