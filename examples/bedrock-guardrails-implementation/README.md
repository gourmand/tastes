# Bedrock Guardrails – Local Example

This example deploys a minimal Amazon Bedrock Guardrail using the `bedrock-guardrails` module.  
Use it to `terraform init/plan/apply` against your own AWS account to verify everything compiles and creates resources.

## Prereqs

- Terraform >= 1.3.0
- AWS provider >= 5.55.0 (or adjust per your environment)
- AWS credentials available to the CLI (one of):
  - `export AWS_PROFILE=your-profile`
  - `export AWS_ACCESS_KEY_ID=...`, `AWS_SECRET_ACCESS_KEY=...`, `AWS_SESSION_TOKEN=...`

## Quickstart

```bash
cd examples/bedrock-guardrails-implementation

# (optional) set region via tfvars
cp terraform.tfvars.example terraform.tfvars

terraform init
terraform plan
terraform apply
```
