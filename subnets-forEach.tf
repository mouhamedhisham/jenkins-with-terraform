resource "aws_subnet" "subnets" {
  for_each = var.subnets

  vpc_id            = aws_vpc.prod.id
  cidr_block        = each.value.cidr_block
  availability_zone = var.azs[each.value.az_index]

  tags = {
    Name = each.key
  }
}