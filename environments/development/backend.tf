terraform {
  cloud {
    organization = "krme-org"

    workspaces {
      name = "kkm-terraform-development"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}
