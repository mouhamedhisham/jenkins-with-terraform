resource "aws_vpc" "prod" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = "vpc-${terraform.workspace}"
  }
}
