output "aws_instance" {
    value = "aws_instance.expense"
}

output "ami_id" {
    value = data.aws_ami.devopspractice.id
}