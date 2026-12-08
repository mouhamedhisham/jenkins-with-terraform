vpc_cidr = "172.16.0.0/16"
azs      = ["eu-north-1a", "eu-north-1b"]

subnets = {
  public-a  = { cidr_block = "172.16.1.0/24", az_index = 0 }
  public-b  = { cidr_block = "172.16.3.0/24", az_index = 1 }
  private-a = { cidr_block = "172.16.2.0/24", az_index = 0 }
  private-b = { cidr_block = "172.16.4.0/24", az_index = 1 }
}
cidr_block_rt = "0.0.0.0/0"