provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project     = "eks-platform"
      ManagedBy   = "terraform"
      Environment = "dev"
    }
  }
}