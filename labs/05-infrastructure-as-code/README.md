# Lab 05: Infrastructure as Code

## Goals

- Define Azure resources as repeatable, reviewable code.
- Validate proposed infrastructure changes before deployment.
- Separate configuration from secrets.

## Activities

1. Choose Bicep or Terraform and define a small set of resources.
2. Parameterize environment-specific settings.
3. Run validation and preview the planned changes.
4. Deploy the definition, then run it again to check for unintended changes.
5. Add a policy or other guardrail and document its purpose.

## Example template

See the [resource group Bicep template](./resource-group/README.md) for a subscription-scoped deployment example.

## Evidence

Keep templates, non-sensitive parameter examples, and validation notes in this folder. Never commit state files or secrets.
