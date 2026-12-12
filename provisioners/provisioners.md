## Terraform Provisioners

## Defination: 
Provisioners in Terraform are used to execute scripts or commands on local or remote machines during resource creation or destruction.

They help perform additional configuration tasks after Terraform creates infrastructure.

## Types of Provisioners:
Terraform has three commonly used provisioners:
```
1. local-exec
2. remote-exec
3. file

- Local-exec = Run command on my laptop.
- Remote-exec = Run command on EC2.
- File = Copy files from laptop to EC2.

```

There are two execution timings:
```
1. creation-time – Executes after resource creation (default).
2. destroy-time – Executes before resource destruction.
```

 ## 1. local-exec Provisioner: 
 
 Execution location: Local machine (Laptop).

Definition: local-exec executes commands or scripts on the local machine where Terraform is running after a resource is created.

Usage:
- Execute shell scripts.
- Run Ansible playbooks.
- Print messages.
- Execute local commands.

Example:
```
resource "aws_instance" "terraform" {
  ami           = "ami-xxxxxxxx"
  instance_type = "t2.micro"

  provisioner "local-exec" {
    command = "echo EC2 instance created successfully"
  }
}
```

Output:
```
EC2 instance created successfully
```

## 2. remote-exec Provisioner

Execution location: Remote EC2 instance.

Definition: remote-exec executes commands or scripts directly on a remote machine after Terraform creates the resource.

Usage:
- Install software on EC2.
- Start or stop services.
- Execute remote shell scripts.
- Configure remote servers.

Example:
```
resource "aws_instance" "terraform" {
  ami           = "ami-xxxxxxxx"
  instance_type = "t2.micro"

  provisioner "remote-exec" {
    inline = [
      "sudo yum install nginx -y",
      "sudo systemctl start nginx",
      "sudo systemctl enable nginx"
    ]

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file("terraform.pem")
      host        = self.public_ip
    }
  }
}
```


## 3. file Provisioner

Execution location: File is copied from the local machine to the remote EC2 instance.

Definition: The file provisioner copies files or directories from the local machine to a remote machine after the resource is created.

Usage:
- Copy configuration files.
- Transfer shell scripts.
- Upload application files.
- Copy certificates or deployment files.

Example:
```
resource "aws_instance" "terraform" {
  ami           = "ami-xxxxxxxx"
  instance_type = "t2.micro"

  provisioner "file" {
    source      = "app.sh"
    destination = "/tmp/app.sh"
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("terraform.pem")
    host        = self.public_ip
  }
}
```

Difference between Provisioner types
Provisioner	Purpose	Execution
local-exec	Execute commands	Local machine
remote-exec	Execute commands	Remote machine
file	Copy files	Local to remote

## Creation-time Provisioner 

Definition: Creation-time provisioners execute commands or scripts after Terraform successfully creates a resource.

It is the default execution time of a provisioner.
Syntax
```
provisioner "local-exec" {
  command = "echo Resource created successfully"
}
```

By default, Terraform executes this after resource creation. You don't need to specify when = create.

## Destroy-time Provisioner

Definition: A destroy-time provisioner executes commands on a local or remote machine before Terraform destroys the associated resource.

- By default, provisioners execute during resource creation.
- when = destroy executes a provisioner before resource destruction.
- Destroy-time provisioners are not executed when a resource is replaced using create_before_destroy.
- Destroy-time provisioners are skipped if the resource block is removed from the configuration before running terraform destroy.
- Provisioners are a last resort for cleanup operations.

Syntax:
```
provisioner "local-exec" {
  when    = destroy
  command = "echo Resource is going to be destroyed"
}
```

