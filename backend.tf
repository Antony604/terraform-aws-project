terraform {
  backend "s3" {
    bucket       = "antony604-tfstate-project03-2165"
    key          = "project03/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
