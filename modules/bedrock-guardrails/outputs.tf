# Minimal, provider-accurate outputs

output "guardrail_arn" {
  description = "ARN of the Bedrock Guardrail (use as guardrailIdentifier)"
  value       = aws_bedrock_guardrail.this.guardrail_arn
}

output "guardrail_name" {
  description = "Guardrail name (echo)"
  value       = var.guardrail_name
}

output "guardrail_version" {
  description = "Published guardrail version string (null if not published)"
  value       = try(aws_bedrock_guardrail_version.this[0].version, null)
}
