#!/bin/bash
# Runs before functional tests (with AWS credentials available).
# Use this for: SSM parameter fetching, build steps (make all), region overrides.
# Example: fetch tfvars from SSM and write to tests/terraform.auto.tfvars
set -euo pipefail
echo "Executing Pre-Entrypoint Helpers"

# The Lambda packages are built by the module itself during apply (terraform_data.bootstrap
# runs `make build`), so no build step is needed here.

# Test inputs (HCP Terraform organization and API token for the tfe provider) are kept in
# SSM Parameter Store as a tfvars document, in us-east-1 in the test account. The resources
# themselves are deployed in the region set in tests/01_mandatory.tftest.hcl.
SSM_REGION="us-east-1"
SSM_PARAMETER="/abp/hcp/functional/terraform-aws-runtask-tf-plan-analyzer/terraform_tests.tfvars"

echo "Get tests/terraform.auto.tfvars from SSM parameter ${SSM_PARAMETER} (${SSM_REGION})"
tfvars=$(aws ssm get-parameter \
  --name "${SSM_PARAMETER}" \
  --with-decryption \
  --query "Parameter.Value" \
  --output text \
  --region "${SSM_REGION}")

# Mask every quoted value (the HCP Terraform token among them) before anything can print it.
while IFS= read -r value; do
  if [ -n "${value}" ]; then echo "::add-mask::${value}"; fi
done < <(printf '%s\n' "${tfvars}" | sed -n 's/^[^=]*=[[:space:]]*"\(.*\)"[[:space:]]*$/\1/p')

printf '%s\n' "${tfvars}" > tests/terraform.auto.tfvars
