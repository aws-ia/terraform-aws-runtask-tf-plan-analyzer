#!/bin/bash
# Runs after functional tests (cleanup).
# Use this for: removing build artifacts, cleaning up terraform.auto.tfvars.
echo "Executing Post-Entrypoint Helpers"

# Remove the Lambda build output and the tfvars fetched from SSM (it holds the HCP Terraform
# token).
make -s clean
rm -f tests/terraform.auto.tfvars
