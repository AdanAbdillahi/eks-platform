terraform {

  backend "s3" {
    bucket       = "eks-platform-tfstate-533267395439"
    key          = "dev/terraform.tfstate"
    region       = "eu-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
