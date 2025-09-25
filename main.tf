provider "aws" { region = "us-east-1" }

resource "aws_instance" "example" {
  ami           = "ami-08982f1c5bf93d976" # Amazon Linux 2023 AMI 2023.8.20250915.0 x86_64 HVM kernel-6.1
  instance_type = "t2.micro"
  tags          = { Name = "OpenTofu-Instance" }
}
