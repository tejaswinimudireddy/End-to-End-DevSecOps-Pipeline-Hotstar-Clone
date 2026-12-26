
# Display VPC ID
output "vpc_id" {
  description = "ID of the Hotstar VPC"
  value       = aws_vpc.hotstar_vpc.id
}

# Display Public Subnet ID
output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.hotstar_public_subnet.id
}

# Display Internet Gateway ID
output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.hotstar_igw.id
}

# Display VPC CIDR
output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.hotstar_vpc.cidr_block
}
