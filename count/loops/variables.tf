variable "common-tags" {
  type = map 
  default = {
    project = "expense"
    environment = "dev"
    terraform = "true"
  }
}

variable "instance_names" {
    type = list(string)
    default = ["mysql", "backend", "frontend"]
}
