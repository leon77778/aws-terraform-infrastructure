resource "aws_vpc" "vpc1_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "vpc1_vpc"
  }
  
}


resource "aws_subnet" "vpc1_subnet" {
    vpc_id = aws_vpc.vpc1_vpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "eu-north-1a"

    tags = {
        Name = "vpc1_subnet"
    }
}

