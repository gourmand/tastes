# tastes - Terraform Modules for AWS

Delicious terraform sample / example modules. Solving your cloud needs securely and with flavor

This repository hosts a collection of reusable, open-source Terraform modules designed to make secure AWS deployments **fast**, **standardized**, and **repeatable**.

---

## Available Modules

| Module                  | Description                                                                                                  | Path                         |
| ----------------------- | ------------------------------------------------------------------------------------------------------------ | ---------------------------- |
| 🛡️ `bedrock-guardrails` | Create and manage Amazon Bedrock Guardrails with content filters, PII, PHI topics, and automated versioning. | `modules/bedrock-guardrails` |

---

## How to Use a Module

```hcl

module "guardrails" {
  source = "github.com/your-org/terraform-modules//modules/bedrock-guardrails?ref=v0.1.0"

  guardrail_name  = "example-guardrail"
  pii_entities    = ["NAME", "EMAIL", "SSN"]
  pii_action      = "BLOCK"
}

```

- Use `ref` to pin a specific version for production.
- Check each module’s `README.md` for inputs and outputs.

---

## Local Testing

Each module has a matching example in `examples/` that you can deploy to a sandbox AWS account.

```bash

cd examples/bedrock-guardrails-implementation
terraform init
terraform apply

```

Clean up with:

```bash

terraform destroy

```

---

## Project Structure

```

terraform-modules/
├─ modules/
│  ├─ bedrock-guardrails/
│  │  ├─ main.tf
│  │  ├─ variables.tf
│  │  ├─ outputs.tf
│  │  ├─ README.md
│  │  └─ examples/
│  │     └─ minimal/
│  └─ ...
├─ examples/
│  └─ bedrock-guardrails-implementation/
├─ docs/
│  ├─ contributing.md
│  ├─ releasing.md
│  └─ ...
├─ .github/workflows/
│  └─ pr-validate.yml
├─ .pre-commit-config.yaml
├─ LICENSE
└─ README.md

```

---

## Contributing

1. Fork and branch from `main`.
2. Run:

```bash

terraform fmt -recursive
terraform validate

```

3. If editing module variables, update `README.md` with [`terraform-docs`](https://terraform-docs.io/).
4. Open a pull request 🚀

---

## Versioning

We use [semantic versioning](https://semver.org/):

- `MAJOR`: breaking changes
- `MINOR`: backward compatible features
- `PATCH`: bugfixes / documentation

---

## Security

Modules are designed with **least privilege** and **secure defaults** in mind.  
All contributions should follow AWS security best practices and organizational tagging standards.

---

## References

- [Terraform Registry](https://registry.terraform.io/)
- [AWS Bedrock Guardrails Documentation](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails.html)
- [terraform-docs](https://terraform-docs.io/)
