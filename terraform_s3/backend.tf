terraform {
  backend "s3" {
    bucket = "devops.lakshmi.1983"
    key    = "terraform-state-files/*.tfstate"
    region = "us-east-2"
    use_lockfile = true
  }
}
