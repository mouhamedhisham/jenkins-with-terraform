resource "aws_route_table_association" "public" {
  for_each = {
    public-a = aws_subnet.subnets["public-a"].id
    public-b = aws_subnet.subnets["public-b"].id
  }

  subnet_id      = each.value
  route_table_id = aws_route_table.public-rt.id
}

resource "aws_route_table_association" "private" {
  for_each = {
    private-a = aws_subnet.subnets["private-a"].id
    private-b = aws_subnet.subnets["private-b"].id
  }

  subnet_id      = each.value
  route_table_id = aws_route_table.private-rt.id
}
