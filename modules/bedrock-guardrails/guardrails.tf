locals {
  # --- Defaults ---
  default_content_filters = [
    { type = "HATE", input_strength = "MEDIUM", output_strength = "MEDIUM" },
    { type = "SEXUAL", input_strength = "MEDIUM", output_strength = "MEDIUM" },
  ]

  effective_content_filters = (
    length(var.content_filters) > 0 ?
    var.content_filters :
    local.default_content_filters
  )

  effective_pii_action = coalesce(var.pii_action, "BLOCK")
}

resource "aws_bedrock_guardrail" "this" {
  name                      = var.guardrail_name
  description               = var.guardrail_description
  blocked_input_messaging   = var.blocked_input_messaging
  blocked_outputs_messaging = var.blocked_output_messaging

  ###############################################
  # Content Filters
  ###############################################
  dynamic "content_policy_config" {
    for_each = var.enable_content_filters ? [1] : []
    content {
      dynamic "filters_config" {
        for_each = local.effective_content_filters
        content {
          type            = filters_config.value.type
          input_strength  = filters_config.value.input_strength
          output_strength = filters_config.value.output_strength
        }
      }
    }
  }

  ###############################################
  # Sensitive Information (PII + optional Regex)
  ###############################################
  sensitive_information_policy_config {

    # --- PII ---
    dynamic "pii_entities_config" {
      for_each = toset(var.pii_entities)
      content {
        type           = pii_entities_config.value
        action         = local.effective_pii_action
      }
    }

    # --- Regex (Optional) ---
    dynamic "regexes_config" {
      for_each = var.enable_phi_regex ? var.phi_regexes : []
      content {
        name           = regexes_config.value.name
        description    = regexes_config.value.description
        pattern        = regexes_config.value.pattern
        action         = regexes_config.value.action
      }
    }
  }

  ###############################################
  # Word Policy
  ###############################################
  dynamic "word_policy_config" {
    for_each = length(var.phi_denied_terms) > 0 ? [1] : []
    content {
      dynamic "words_config" {
        for_each = var.phi_denied_terms
        content {
          text = words_config.value
        }
      }

      dynamic "managed_word_lists_config" {
        for_each = var.enable_profanity_filter ? [1] : []
        content {
          type = "PROFANITY"
        }
      }
    }
  }

  ###############################################
  # Topic Policy
  ###############################################
  dynamic "topic_policy_config" {
    for_each = length(var.topics) > 0 ? [1] : []
    content {
      dynamic "topics_config" {
        for_each = var.topics
        content {
          name       = topics_config.value.name
          type       = topics_config.value.type
          definition = topics_config.value.definition
          examples   = topics_config.value.examples
        }
      }
    }
  }
}

###############################################
# Versioning
###############################################
resource "null_resource" "version_bump" {
  triggers = {
    bump = var.version_bump
  }
}

resource "aws_bedrock_guardrail_version" "this" {
  count         = var.publish_version ? 1 : 0
  guardrail_arn = aws_bedrock_guardrail.this.guardrail_arn
  description   = var.version_description
  skip_destroy  = var.version_skip_destroy

  lifecycle {
    replace_triggered_by = [aws_bedrock_guardrail.this, null_resource.version_bump]
  }
}
