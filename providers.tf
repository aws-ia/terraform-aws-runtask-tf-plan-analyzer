terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.72.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">=3.4.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "~>2.2.0"
    }
    time = {
      source  = "hashicorp/time"
      version = ">= 0.6.0"
    }
  }

  provider_meta "aws" {
    user_agent = [
      "AWS/1.0 aws-ia/runtask-tf-plan-analyzer:1.0.0",
    ]
  }
}

# for Cloudfront WAF only - must be in us-east-1
provider "aws" {
  region = "us-east-1"
  alias  = "cloudfront_waf"
}
