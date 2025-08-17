output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "VPCのCIDRブロック"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "パブリックサブネットID"
  value       = aws_subnet.public[*].id
}

output "public_subnet_cidr_blocks" {
  description = "パブリックサブネットのCIDRブロック"
  value       = aws_subnet.public[*].cidr_block
}

output "internet_gateway_id" {
  description = "インターネットゲートウェイID"
  value       = aws_internet_gateway.main.id
}

output "route_table_id" {
  description = "パブリックルートテーブルID"
  value       = aws_route_table.public.id
}
