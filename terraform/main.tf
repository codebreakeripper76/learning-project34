provider "aws" {}
data "aws_ami" "example" {
    owners = ["amazon"]
    most_recent = true
    filter { 
         name = "architecture" 
         values = ["x86_64"] 
        # Use "arm64" if using Graviton instances (e.g., t4g, m6g) 
         }
filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }





}

resource "aws_instance" "example" {
    ami = data.aws_ami.example.id
    instance_type = "t3.micro"

}

output "public_ip" {
    value = resource.aws_instance.example.public_ip
}

output "arn" {
    value = resource.aws_instance.example.arn
}
