# Variable preferences in terraform
# 1. Command line
# 2. terraform tfvars --> $ terraform plan  -var="instance_type=t3.large" 
# 3. Environment variables --> $ export TF_VAR_instance_type=t3.xlarge
# 4. default (in variables) --> In variable.tf file
# 5. Prompt --> asks during execution

variable "ami_id" {
  type        = string
  default     = "ami-0eec78ea4cbaaf5bd"
  description = "This is an ami id of AWS devops practice which is RHEL-10"
}

variable "instance_type" {
    type = string
    # default = "t3.micro"
    description = "Instance used is t3.micro"
}

variable "tags" {
    type = map
    default = {
        Name = "backend"
        Project = "expense"
        Environment = "DEV"
        component = "backend"
        terraform = "true"
    }
}

variable "sg_name" {
    type = string
    default = "allow_sshh"
}

variable "ingress_from_port" {
    type = number
    default = 22
}

variable "ingress_to_port" {
    type = number
    default = 22
}

variable "ingress_protocol" {
    type = string
    default = "tcp"
}

variable "ingress_cidr" {
    type = list(string)
    default = ["0.0.0.0/0"]
}