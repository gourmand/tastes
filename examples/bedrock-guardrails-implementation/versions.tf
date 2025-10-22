terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      # If you can't upgrade yet, "~> 5.0" also works with the simplified module
      version = ">= 5.55.0, < 6.0.0"
    }
  }
}