# locals are like variables but it can have some extra capabilities. You can store expressions and intermediate values in locals
# Variables can be overriden but locals can't be overriden

# Variables and locals both can store values, but locals have some extra capabilities
#locals can store expressions, terraform cn run them and get the values
#locals can use variables inside but variables can't refer locals
#

locals {
    domain_name = "devsecoops.online"
    zone_id = "Z07351161PF5OSUWK44EH"
    # count.index will not work in locals
}