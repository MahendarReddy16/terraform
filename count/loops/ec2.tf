resource "aws_instance" "tf_count" {
    # count = 3
    count = length(var.instance_names)
    ami           = "ami-0eec78ea4cbaaf5bd"
    instance_type = "t3.micro"
    vpc_security_group_ids = ["sg-078cf3df21e9e9369"]
    tags = merge (
        var.common-tags,
        {
            Name = var.instance_names[count.index]
        }
        )
}