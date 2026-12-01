variable "instance_names" {
    type = list(string)
    default = ["mysql", "backend", "frontend"]
}

variable "common-tags" {
    type = map
    default = {
        project = "expense"
        environment = "dev"
        terraform = "true"
    }
}

# variable "zone_id" {
#     default = "Z07351161PF5OSUWK44EH"
# }

# variable "domain_name" {
#     default = "devsecoops.online"
# }