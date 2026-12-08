resource "aws_route_table" "private-rt" {
  vpc_id = aws_vpc.prod.id

  route {
    cidr_block     = var.cidr_block_rt
    nat_gateway_id = aws_nat_gateway.nat.id
  }
}
