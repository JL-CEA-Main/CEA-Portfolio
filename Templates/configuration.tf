# Providers: Which cloud providers or services Terraform will interact with.
provider "aws" {
    region = "us-east-1"
}

# Resources: Infrastructure Components You Want to Create
resource "aws_instance" "example" {
    ami           = "ami-00e801948462f718a"
    instance_type = "t3.micro"
    tags = {
        Name = "Ec2Instance"
    }
}

# Variable: Make Configurations Flexible and Reusable
variable "instance_type" {
    description = "Type of EC2 instance"
    default     = "t3.micro"
}

resource "aws_instance" "example" {
    ami           = "ami-00e801948462f718a"
    instance_type = var.instance_type
    tags = {
        Name = "Ec2Instance"
    }
}

#Outputs: Specifies Output Values to Retrieve After Applying Configuration
output "instance_id" {
    description = "The ID of the EC2 instance"
    value       = aws_instance.example.id
}

