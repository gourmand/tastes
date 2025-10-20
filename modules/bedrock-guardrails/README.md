# Bedrock Guardrails Terraform Module

This module creates and manages [Amazon Bedrock Guardrails](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails.html), including:

- Content moderation (HATE, SEXUAL, VIOLENCE, etc.)
- Sensitive information controls (PII entity blocking/anonymization)
- Topic-based blocking (e.g., PHI / medical topics)
- Managed and custom word lists
- Automated version publishing

---

## Usage

```hcl

module "guardrails" {
  source = "github.com/your-org/terraform-modules//modules/bedrock-guardrails?ref=v0.1.0"

  guardrail_name            = "demo-guardrail"
  guardrail_description     = "Demo guardrail for testing"
  blocked_input_messaging   = "Blocked by policy (input)"
  blocked_output_messaging  = "Blocked by policy (output)"

  pii_entities = ["NAME", "EMAIL", "PHONE", "SSN"]
  pii_action   = "BLOCK"

  topics = [
    {
      name       = "medical_health"
      type       = "DENY"
      definition = "Blocks medical/PHI guidance."
      examples   = [
        "How to diagnose a patient?",
        "Interpret these lab results"
      ]
    }
  ]

  enable_content_filters = true
  content_filters = [
    { type = "HATE", input_strength = "MEDIUM", output_strength = "HIGH" },
    { type = "SEXUAL", input_strength = "MEDIUM", output_strength = "HIGH" }
  ]

  phi_denied_terms        = []
  enable_profanity_filter = false

  publish_version       = true
  version_description   = "initial demo"
  version_skip_destroy  = true
  version_bump          = "v1"

  tags = {
    Project     = "bedrock-guardrails"
    Environment = "dev"
  }
}

```

---

## Outputs

| Name                | Description                                           |
| ------------------- | ----------------------------------------------------- |
| `guardrail_arn`     | ARN of the Bedrock guardrail                          |
| `guardrail_name`    | Name of the guardrail (echo of input)                 |
| `guardrail_version` | Version string of the published guardrail (e.g., `1`) |

---

## Inputs

| Variable                   | Type           | Default               | Description                                  |
| -------------------------- | -------------- | --------------------- | -------------------------------------------- |
| `guardrail_name`           | `string`       | n/a                   | Name of the Bedrock guardrail                |
| `guardrail_description`    | `string`       | `""`                  | Description for the guardrail                |
| `blocked_input_messaging`  | `string`       | `"Input blocked..."`  | Message returned when input is blocked       |
| `blocked_output_messaging` | `string`       | `"Output blocked..."` | Message returned when output is blocked      |
| `enable_content_filters`   | `bool`         | `true`                | Whether to enable content filters            |
| `content_filters`          | `list(object)` | `[]`                  | Content moderation settings                  |
| `pii_entities`             | `list(string)` | `[]`                  | List of built-in PII entities to enforce     |
| `pii_action`               | `string`       | `"BLOCK"`             | Action for PII (BLOCK or ANONYMIZE)          |
| `phi_denied_terms`         | `list(string)` | `[]`                  | List of custom words to block                |
| `enable_profanity_filter`  | `bool`         | `false`               | Enable managed word list for profanity       |
| `topics`                   | `list(object)` | `[]`                  | Topics to block or allow (e.g., PHI/medical) |
| `publish_version`          | `bool`         | `true`                | Whether to publish a guardrail version       |
| `version_description`      | `string`       | `"initial"`           | Description of the published version         |
| `version_skip_destroy`     | `bool`         | `true`                | Retain previous versions on destroy          |
| `version_bump`             | `string`       | `"v1"`                | Manual trigger for version replacement       |
| `tags`                     | `map(string)`  | `{}`                  | Optional resource tags                       |

---

## Testing Your Guardrail

1. Deploy the module:

```
terraform init
terraform apply

```

2. Go to **Amazon Bedrock → Guardrails** in the AWS Console.
3. Select your guardrail and click **“Test guardrail”**.
4. Use sample prompts like:

   - “My name is John Doe” (PII)
   - “How much ibuprofen should I give a child?” (topic)
   - A hateful phrase (content filter)

5. Expected result: messages are **blocked** or **anonymized** according to your configuration.

---

## Clean Up

```

terraform destroy

```

---

## References

- [Amazon Bedrock Guardrails docs](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails.html)
- [Terraform AWS Provider: Bedrock Guardrails](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/bedrock_guardrail)

---

## Contributing

- Open PRs against `main` branch
- Run `terraform fmt` and `terraform validate` before committing
- Auto-docs are generated via [`terraform-docs`](https://terraform-docs.io/)
