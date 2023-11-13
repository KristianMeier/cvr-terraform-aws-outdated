resource "aws_internet_gateway" "mtc_internet_gateway" {
  vpc_id = module.vpc.vpc_id

  tags = {
    Name = "dev-igw"
  }
}