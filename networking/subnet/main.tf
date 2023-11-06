resource "aws_subnet" "mtc_public_subnet" {
  vpc_id                  = module.vpc.vpc_id
  cidr_block              = "10.123.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "eu-north-1a"

  tags = {
    Name = "dev-public"
  }
}

resource "aws_subnet" "mtc_public_subnet_2" {
  vpc_id                  = module.vpc.vpc_id
  cidr_block              = "10.123.2.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "eu-north-1b"

  tags = {
    Name = "dev-public-eu-north-1b"
  }
}