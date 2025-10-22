provider "aws" {
  region = var.region

  # (Optional) apply org-wide tags automatically
  # default_tags {
  #   tags = {
  #     Project     = "bedrock-guardrails-example"
  #     Environment = "dev"
  #   }
  # }
}