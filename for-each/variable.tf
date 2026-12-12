variable "instances" {
  type        = map
  default     = {
    mysql = "t3.small"
    backend = "t3.micro"
    frontend = "t3.micro"
  }
  description = "assigning the key values to for_each"
}


variable "zone_id" {
    default = "Z07351161PF5OSUWK44EH"
}

variable "domain_name" {
    default = "devsecoops.online"
}