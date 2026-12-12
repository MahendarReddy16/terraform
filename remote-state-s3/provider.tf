terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket = "devsecoops-s3-remote-state"
    key    = "devops-remote-demo"
    region = "us-east-1"
    # dynamodb_table = "devsecoops-locking"
    use_lockfile = true
  }
}

# Configure the AWS Provider
provider "aws" {
    # Configuration options
    region = "us-east-1"
}
