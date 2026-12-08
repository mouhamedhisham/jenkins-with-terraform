vpc_cidr = "10.0.0.0/16"

azs = ["eu-north-1a", "eu-north-1b"]

subnets = {
  public-a  = { cidr_block = "10.0.1.0/24", az_index = 0 }
  public-b  = { cidr_block = "10.0.3.0/24", az_index = 1 }
  private-a = { cidr_block = "10.0.2.0/24", az_index = 0 }
  private-b = { cidr_block = "10.0.4.0/24", az_index = 1 }
}
cidr_block_rt = "0.0.0.0/0"      