output "guardrail_id" {
  description = "ID of the Bedrock Guardrail"
  value       = aws_bedrock_guardrail.this.id
}

output "guardrail_arn" {
  description = "ARN of the Bedrock Guardrail"
  value       = aws_bedrock_guardrail.this.guardrail_arn
}

output "guardrail_version_arn" {
  description = "ARN of the published guardrail version (if created)"
  value       = try(aws_bedrock_guardrail_version.this[0].arn, null)
}
