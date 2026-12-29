terraform {
  required_version = ">= 1.11"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # where the state file is kept
  backend "s3" {
    bucket       = "tf-state-vishnu-2026"
    key          = "jenkins-demo/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-south-1"
}

# looks up the latest Amazon Linux image
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# the server to create
resource "aws_instance" "demo" {
  ami           = data.aws_ssm_parameter.al2023.value
  instance_type = "t3.micro"

  tags = {
    Name = "jenkins-terraform-demo"
  }
}

output "instance_id" {
  value = aws_instance.demo.id
}
