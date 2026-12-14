#this is the first vpc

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


resource "aws_subnet" "vpc1_subnet2" {
    vpc_id = aws_vpc.vpc1_vpc.id
    cidr_block = "10.0.2.0/24"
    availability_zone = "eu-north-1b"

    tags = {
        Name = "vpc1_subnet2"
    }
}









moved {
  from = aws_vpc.project_vpc
  to   = aws_vpc.vpc1_vpc
}