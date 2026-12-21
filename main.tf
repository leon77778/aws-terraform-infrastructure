#this is the first vpc

resource "aws_vpc" "vpc1_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "vpc1_vpc"
  }

}


resource "aws_subnet" "vpc1_subnet" {
  vpc_id            = aws_vpc.vpc1_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "eu-north-1a"

  tags = {
    Name = "vpc1_subnet"
  }

}


resource "aws_subnet" "vpc1_subnet2" {
  vpc_id            = aws_vpc.vpc1_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "eu-north-1b"

  tags = {
    Name = "vpc1_subnet2"
  }
}



resource "aws_internet_gateway" "vpc1_igw" {
  vpc_id = aws_vpc.vpc1_vpc.id

  tags = {
    Name = "vpc1_igw"
  }
}

resource "aws_route_table" "vpc1_route_table" {
  vpc_id = aws_vpc.vpc1_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.vpc1_igw.id
  }

  tags = {
    Name = "vpc1_route_table"
  }
}

resource "aws_route_table_association" "vpc1_route_table_association" {
  subnet_id      = aws_subnet.vpc1_subnet.id
  route_table_id = aws_route_table.vpc1_route_table.id
}
resource "aws_route_table_association" "vpc1_route_table_association2" {
  subnet_id      = aws_subnet.vpc1_subnet2.id
  route_table_id = aws_route_table.vpc1_route_table.id
}

resource "aws_subnet" "vpc1_private_subnet1" {
  vpc_id            = aws_vpc.vpc1_vpc.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "eu-north-1a"

  tags = {
    Name = "vpc1_private_subnet1"
  }
}


resource "aws_subnet" "vpc1_private_subnet2" {
  vpc_id            = aws_vpc.vpc1_vpc.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "eu-north-1b"

  tags = {
    Name = "vpc1_private_subnet2"
  }
}

resource "aws_route_table" "vpc1_private_route_table" {
  vpc_id = aws_vpc.vpc1_vpc.id

  tags = {
    Name = "vpc1_private_route_table"
  }


}
resource "aws_route_table_association" "vpc1_private_route_table_association1" {
  subnet_id      = aws_subnet.vpc1_private_subnet1.id
  route_table_id = aws_route_table.vpc1_private_route_table.id
}
resource "aws_route_table_association" "vpc1_private_route_table_association2" {
  subnet_id      = aws_subnet.vpc1_private_subnet2.id
  route_table_id = aws_route_table.vpc1_private_route_table.id
}

resource "aws_security_group" "vpc1_sg" {
  name        = "vpc1_sg"
  description = "Security group for VPC1"
  vpc_id      = aws_vpc.vpc1_vpc.id
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "instance1" {
  ami                         = "ami-0a925b514f77b3e1e"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.vpc1_subnet.id
  vpc_security_group_ids      = [aws_security_group.vpc1_sg.id]
  associate_public_ip_address = true
  user_data                   = <<-EOF
  #!/bin/bash
  dnf install -y httpd
  systemctl enable httpd
  systemctl start httpd
  echo "My first AWS Terraform project" > /var/www/html/index.html
EOF

  tags = {
    Name = "instance1"
  }
}

output "website_url" {
  value = "http://${aws_instance.instance1.public_ip}"
}





























































moved {
  from = aws_vpc.project_vpc
  to   = aws_vpc.vpc1_vpc
}