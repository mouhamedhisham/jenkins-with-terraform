resource "aws_route_table" "public-rt" {
  vpc_id = aws_vpc.prod.id

  route {
    cidr_block = var.cidr_block_rt
    gateway_id = aws_internet_gateway.igw.id
  }
}