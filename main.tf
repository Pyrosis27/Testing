# 1. The Provider Block
# This tells Terraform we want to use AWS and deploy in the US East 1 region.
provider "aws" {
  region = "us-east-1"
}

# 2. The Resource Block
# "aws_instance" is the type of resource we want to create.
# "my_first_server" is the name we are giving it inside Terraform (for reference).
resource "aws_instance" "my_first_server" {
  
  # This is the Amazon Machine Image (AMI) for an Ubuntu server in us-east-1.
  # (Note: AMIs change frequently, but this is a standard Free Tier eligible one).
  ami           = "ami-0c7217cdde317cfec" 
  
  # The size of the server. t2.micro is Free Tier eligible.
  instance_type = "t2.micro"

  # We can add tags to easily identify the server in the AWS Console.
  tags = {
    Name = "MyTerraformEC2"
  }
}