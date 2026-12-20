#vpc
resource "aws_vpc" "dev_vpc" {
  cidr_block = var.vpc_cidr
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-${var.environment}-vpc"
  }
}

#Internet gateway for public subnet internet access
resource "aws_internet_gateway" "dev_igw" {
  vpc_id = aws_vpc.dev_vpc.id

  tags = {
    Name = "${var.project_name}-${var.environment}-igw"
  }
}

# Get AZ's in the region
data "aws_availability_zones" "available" {
  state = "available"
}

#Public subnets in two availability zones
resource "aws_subnet" "public_subnet_az1" {
    vpc_id = aws_vpc.dev_vpc.id
    cidr_block = var.public_subnet_az1_cidr
    availability_zone = data.aws_availability_zones.available.names[0]
    map_public_ip_on_launch = true

    tags = {
        Name = "${var.project_name}-${var.environment}-public-subnet-az1"
    }
}

resource "aws_subnet" "public_subnet_az2" {
    vpc_id = aws_vpc.dev_vpc.id
    cidr_block = var.public_subnet_az2_cidr
    availability_zone = data.aws_availability_zones.available.names[1]
    map_public_ip_on_launch = true

    tags = {
        Name = "${var.project_name}-${var.environment}-public-subnet-az2"
    }
}

#Private app subnets in two availability zones
resource "aws_subnet" "private_app_subnet_az1" {
    vpc_id = aws_vpc.dev_vpc.id
    cidr_block = var.private_app_subnet_az1_cidr
    availability_zone = data.aws_availability_zones.available.names[0]
    map_public_ip_on_launch = false

    tags = {
        Name = "${var.project_name}-${var.environment}-private-app-subnet-az1"
    }
}
resource "aws_subnet" "private_app_subnet_az2" {
    vpc_id = aws_vpc.dev_vpc.id
    cidr_block = var.private_app_subnet_az2_cidr
    availability_zone = data.aws_availability_zones.available.names[1]
    map_public_ip_on_launch = false

    tags = {
        Name = "${var.project_name}-${var.environment}-private-app-subnet-az2"
    }
}

#Private data subnets in two availability zones
resource "aws_subnet" "private_data_subnet_az1" {
    vpc_id = aws_vpc.dev_vpc.id
    cidr_block = var.private_data_subnet_az1_cidr
    availability_zone = data.aws_availability_zones.available.names[0]
    map_public_ip_on_launch = false

    tags = {
        Name = "${var.project_name}-${var.environment}-private-data-subnet-az1"
    }
}
resource "aws_subnet" "private_data_subnet_az2" {
    vpc_id = aws_vpc.dev_vpc.id
    cidr_block = var.private_data_subnet_az2_cidr
    availability_zone = data.aws_availability_zones.available.names[1]
    map_public_ip_on_launch = false

    tags = {
        Name = "${var.project_name}-${var.environment}-private-data-subnet-az2"
    }
}


#Route table for public subnets
resource "aws_route_table" "public_route_table" {
    vpc_id = aws_vpc.dev_vpc.id

    route {
        cidr_block = var.anywhere_cidr
        gateway_id = aws_internet_gateway.dev_igw.id
    }

    tags = {
        Name = "${var.project_name}-${var.environment}-public-rt"
    }
}

#Associate public subnets with the public route table
resource "aws_route_table_association" "public_subnet_az1_association" {
    subnet_id = aws_subnet.public_subnet_az1.id
    route_table_id = aws_route_table.public_route_table.id
}

resource "aws_route_table_association" "public_subnet_az2_association" {
    subnet_id = aws_subnet.public_subnet_az2.id
    route_table_id = aws_route_table.public_route_table.id
}