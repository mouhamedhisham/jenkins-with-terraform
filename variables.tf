variable "vpc_cidr" {
  type = string

}

variable "azs" {
  type = list(string)
}

variable "subnets" {
  type = map(object({
    cidr_block = string
    az_index   = number
  }))
}


variable "cidr_block_rt" {
  type = string

}





