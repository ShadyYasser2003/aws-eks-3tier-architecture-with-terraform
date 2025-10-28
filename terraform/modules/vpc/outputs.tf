# terraform/modules/vpc/outputs.tf

########################
# VPC Outputs
########################

# ID الخاص بالـ VPC
output "vpc_id" {
  description = "معرّف الـ VPC"
  value       = aws_vpc.this.id
}

# CIDR Block الخاص بالـ VPC
output "vpc_cidr_block" {
  description = "CIDR الخاص بالـ VPC"
  value       = aws_vpc.this.cidr_block
}

# Public Subnets IDs
output "public_subnet_ids" {
  description = "قائمة الـ IDs الخاصة بالـ Public Subnets"
  value       = aws_subnet.public[*].id
}

# Private Subnets IDs
output "private_subnet_ids" {
  description = "قائمة الـ IDs الخاصة بالـ Private Subnets"
  value       = aws_subnet.private[*].id
}

# Route Tables
output "public_route_table_id" {
  description = "ID الخاص بالـ Public Route Table"
  value       = aws_route_table.public.id
}

output "private_route_table_id" {
  description = "ID الخاص بالـ Private Route Table"
  value       = aws_route_table.private.id
}

# NAT Gateway
output "nat_gateway_id" {
  description = "ID الخاص بالـ NAT Gateway"
  value       = aws_nat_gateway.this.id
}

# Elastic IP
output "nat_eip" {
  description = "عنوان الـ Elastic IP المستخدم في NAT"
  value       = aws_eip.nat.public_ip
}

# Internet Gateway
output "internet_gateway_id" {
  description = "ID الخاص بالـ Internet Gateway"
  value       = aws_internet_gateway.this.id
}
