
# Create VPC
resource "aws_vpc" "hotstar_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-vpc"
  }
}

# Create Internet Gateway
resource "aws_internet_gateway" "hotstar_igw" {
  vpc_id = aws_vpc.hotstar_vpc.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}

# Create Public Subnet
resource "aws_subnet" "hotstar_public_subnet" {
  vpc_id                  = aws_vpc.hotstar_vpc.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet"
  }
}

# Create Route Table
resource "aws_route_table" "hotstar_public_rt" {
  vpc_id = aws_vpc.hotstar_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.hotstar_igw.id
  }

  tags = {
    Name = "${var.project_name}-public-rt"
  }
}

# Associate Route Table with Public Subnet
resource "aws_route_table_association" "hotstar_public_rta" {
  subnet_id      = aws_subnet.hotstar_public_subnet.id
  route_table_id = aws_route_table.hotstar_public_rt.id
}
