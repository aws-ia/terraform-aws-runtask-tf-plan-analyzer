# Changelog

## [Unreleased]

## [v1.2.0]

### Added

- ABP v2 repository layout from `terraform-aws-template`: the `ci.yml` and `publication.yml`
  workflows, `.github/CODEOWNERS`, `AUTHOR_GUIDE.md`, `.template-version` and the template's
  TFLint config and entrypoint helpers.
- `hashicorp/time` in `required_providers` (`>= 0.6.0`); the module already used `time_sleep`.

### Changed

- Removed the ABP v1 automation (`.project_automation/`, `.project_config.yml`,
  `.copier-answers.yml`, tfsec config, root `CODEOWNERS`).
- The `Makefile` is now the template's. `make build` packages the Lambda functions, as before;
  `make all` now runs fmt, validate, lint and docs instead of the Lambda build. The README
  usage section says `make build`.
- The aws-ia user agent is on one line in `providers.tf`, at the current version.

### Fixed

- Leaving `run_task_iam_roles` unset (default `null`) no longer fails the plan with
  `length(null)`.

## [v1.1.0]

### Added

- aws-ia user agent in `provider_meta "aws"` (#36).
- A second Lambda permission (`lambda:InvokeFunction`) for CloudFront to the function URL, which
  CloudFront origin access control now requires.

### Changed

- Docs refer to Claude Sonnet 4; Python dependencies updated (`boto3` 1.40.49,
  `requests` 2.32.5, `markdown_to_json` 2.1.2, `aws-secretsmanager-caching` 1.1.3) (#34, #28).

## [1.0.0] - 2025-10-03

### Added
- Enhanced AI analysis with structured impact assessment including security concerns, configuration issues, operational impact, and recommendations
- Improved error handling and JSON parsing for Bedrock responses
- Better AMI analysis with direct technical output

### Changed
- **BREAKING**: Updated default Bedrock model from `anthropic.claude-3-sonnet-20240229-v1:0` to `global.anthropic.claude-sonnet-4-20250514-v1:0` (supports cross-region inference profiles)
- Increased default Lambda timeout from 120 seconds to 300 seconds for better performance with Claude 4.0
- Restructured AI prompts for more focused and technical analysis output
- Improved system prompts to reduce conversational language in responses
- Enhanced JSON response parsing with better error handling and fallback mechanisms
