# To query data dynamically we use data sources

data "aws_ami" "devopspractice" {
    most_recent  = true
    owners = ["973714476881"]

filter {
    name   = "name"
    values = ["Redhat-10-DevOps-Practice"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
