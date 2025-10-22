variable "guardrail_name" {
  description = "Name of the Bedrock guardrail"
  type        = string
}

variable "guardrail_description" {
  description = "Description of the guardrail"
  type        = string
  default     = "Terraform-managed guardrail"
}

variable "blocked_input_messaging" {
  type        = string
  default     = "Input blocked due to sensitive information."
}

variable "blocked_output_messaging" {
  type        = string
  default     = "Output blocked due to sensitive information."
}

# --- Content Filters ---
variable "enable_content_filters" {
  description = "Whether to enable default content filters"
  type        = bool
  default     = true
}

variable "content_filters" {
  description = "List of content filters"
  type = list(object({
    type            = string
    input_strength  = string
    output_strength = string
  }))
  default = []
}

# --- PII ---
variable "pii_entities" {
  description = "List of PII entities to block"
  type        = list(string)
  default     = ["NAME", "EMAIL", "PHONE"]
}

variable "pii_action" {
  description = "Action to take on detected PII"
  type        = string
  default     = "BLOCK"
}

# --- Regex ---
variable "enable_phi_regex" {
  description = "Enable PHI regex matching"
  type        = bool
  default     = false
}

variable "phi_regexes" {
  description = "Custom regex filters for PHI"
  type = list(object({
    name        = string
    description = string
    pattern     = string
    action      = string
  }))
  default = []
}

# --- Words ---
variable "phi_denied_terms" {
  description = "Custom words to block"
  type        = list(string)
  default     = []
}

variable "enable_profanity_filter" {
  description = "Enable built-in profanity filter"
  type        = bool
  default     = false
}

# --- Topics ---
variable "topics" {
  description = "Topics to block or allow"
  type = list(object({
    name       = string
    type       = string
    definition = string
    examples   = list(string)
  }))
  default = []
}

# --- Versioning ---
variable "publish_version" {
  description = "Whether to publish a guardrail version after creation"
  type        = bool
  default     = true
}

variable "version_description" {
  description = "Description of the guardrail version"
  type        = string
  default     = "Automated publish from Terraform"
}

variable "version_skip_destroy" {
  description = "Retain old version on destroy"
  type        = bool
  default     = true
}

variable "version_bump" {
  description = "Manual trigger for version replacement"
  type        = string
  default     = "v1"
}
