resource "aws_instance" "terraform-provisioners" {
  ami           = "ami-0eec78ea4cbaaf5bd"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_ssh_terraform.id]

  tags = {
    Name = "terraform-provisioners"
  }

  # local-exec --->exectes in local system
  provisioner "local-exec" {
    command = "echo The server's IP address is ${self.private_ip}"
  }

  provisioner "file" {
    source      = "${path.module}/bootstrap.sh"
    destination = "/tmp/bootstrap.sh"

  connection {
      type        = "ssh"
      host        = self.public_ip
      user        = "ec2-user"
      password    = "DevOps321"
      timeout     = "5m"
    }
  }
  #By default, provisioners execute during resource creation.
    provisioner "remote-exec" {
    inline = [
      "sudo dnf install ansible -y",
      "sudo dnf install nginx -y",
      "echo  sudo tee /var/www/html/index.html",
      "sudo systemctl enable nginx",
      "sudo systemctl restart nginx"
    ]
    }

    provisioner "local-exec" {
    when    = destroy
    command = "echo Resource is going to be destroyed"
    inline = [
      "sudo systemctl stop nginx"
    ]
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
   ingress {
        from_port        = 80
        to_port          = 80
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
