terraform {
  cloud {
    organization = "krme-org"

    workspaces {
      name = "kkm-terraform-production"
    }
  }
}

provider "aws" {
  region = "us-west-1"
}
