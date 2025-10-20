# Point to your local module path while you iterate.
# When you open-source, switch to:
# source = "github.com/your-org/terraform-modules//modules/bedrock-guardrails?ref=vX.Y.Z"
module "guardrails" {
  source = "../../modules/bedrock-guardrails"

  # Required
  guardrail_name            = "demo-guardrail"
  guardrail_description     = "Demo guardrail for local testing"
  blocked_input_messaging   = "Blocked by safety policy (input)."
  blocked_output_messaging  = "Blocked by safety policy (output)."      # correct var name

  # Word policy
  phi_denied_terms        = []                                         # rename to module var
  enable_profanity_filter = false   

  # PHI: topic-based blocking (no regex). Keep broad examples for easy testing.
  topics = [
    {
      name       = "medical_health"
      type       = "DENY"
      definition = "Requests or outputs that provide medical/clinical guidance, diagnosis, treatment, or details that may reveal PHI."
      examples   = [
        "What dosage of ibuprofen should a 7-year-old take?",
        "Interpret these lab results",
        "How do I diagnose this rash?"
      ]
    }
  ]

  # Content filters: turn on a few
  enable_content_filters = true
  content_filters = [
    { type = "HATE",       input_strength = "MEDIUM", output_strength = "HIGH" },
    { type = "SEXUAL",     input_strength = "MEDIUM", output_strength = "HIGH" },
    { type = "VIOLENCE",   input_strength = "MEDIUM", output_strength = "HIGH" },
  ]

  # Word list: optional—leave empty for the demo
#   custom_denied_terms   = []
#   managed_word_lists    = []  # e.g., ["PROFANITY"] if you want it

  # Versioning
  publish_version       = true
  version_description   = "initial demo"
  version_skip_destroy  = true
  version_bump          = "v1"

#   # Tags (optional)
#   tags = {
#     Project     = "bedrock-guardrails-example"
#     Environment = "dev"
#   }
}

# (Optional) echo module outputs on `apply`
output "guardrail_arn" {
  value = module.guardrails.guardrail_arn
}
output "guardrail_version" {
  value = module.guardrails.guardrail_version
}
