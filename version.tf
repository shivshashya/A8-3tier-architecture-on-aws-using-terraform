terraform {
  required_version = "1.13.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.0.0" # >= 3.0.0 and < 4.0.0
    }
  }
}

provider "aws" {
  region = var.region
}

#Using local backend
terraform {
  backend "local" {
    path = "terraform.tfstate"
  }
}
