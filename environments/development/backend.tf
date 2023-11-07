terraform {
  cloud {
    organization = "krme-org"

    workspaces {
      name = "kkm-terraform-development"
    }
  }
}

provider "aws" {
  region     = "eu-north-1"
  access_key = data.aws_ssm_parameter.aws_access_key.value
  secret_key = data.aws_ssm_parameter.aws_secret_key.value
}
