resource "aws_instance" "terraform" {
    for_each = var.instances # this instances is map
    # for_each will give us a special variable with name each
    ami           = "ami-0eec78ea4cbaaf5bd" # It may change over time
    instance_type = each.value
    vpc_security_group_ids = [aws_security_group.allow_ssh_terraform.id]

    tags = {
        Name = each.key
    }
}

resource "aws_security_group" "allow_ssh_terraform" {
  name        = "allow_sshd"
  description = "Allow ssh port number 22 for ssh access"


   ingress {
        from_port        = 22
        to_port          = 22
        protocol         = "tcp"
        cidr_blocks      = ["0.0.0.0/0"]
        ipv6_cidr_blocks = ["::/0"]
  }

  # Usually we allow everything in egress

   egress {
        from_port        = 0
        to_port          = 0
        protocol         = "-1"
        cidr_blocks      = ["0.0.0.0/0"] #allow everyone
        ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "allow-sshh"
  }
}
