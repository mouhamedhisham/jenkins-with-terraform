
/*
resource "aws_subnet" "private-subnet-1" {
  # Create the first private subnet in the production VPC.
  vpc_id     = aws_vpc.prod.id
  # Assign this subnet its configured private CIDR block.
  cidr_block = var.cidr_block_private_1

  # Name the subnet using the current Terraform workspace.
  tags = {
    Name = "${terraform.workspace}-private-subnet-1"
  }
}

resource "aws_subnet" "private-subnet-2" {
  # Create the second private subnet in the production VPC.
  vpc_id     = aws_vpc.prod.id
  # Assign this subnet its configured private CIDR block.
  cidr_block = var.cidr_block_private_2

  # Name the subnet using the current Terraform workspace.
  tags = {
    Name = "${terraform.workspace}-private-subnet-2"
  }
}
*/
