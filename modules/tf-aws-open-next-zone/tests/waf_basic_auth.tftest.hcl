# The WAF rules depend on mocked values which must be known at plan time, this needs Terraform 1.11 or later.
# Plan-only tests: every provider is mocked, so no AWS credentials are needed
# and nothing is created.

mock_provider "aws" {
  override_during = plan

  mock_resource "aws_iam_role" {
    defaults = { arn = "arn:aws:iam::123456789012:role/mock" }
  }

  mock_resource "aws_iam_policy" {
    defaults = { arn = "arn:aws:iam::123456789012:policy/mock" }
  }

  mock_resource "aws_lambda_function" {
    defaults = {
      arn           = "arn:aws:lambda:us-east-1:123456789012:function:mock"
      qualified_arn = "arn:aws:lambda:us-east-1:123456789012:function:mock:1"
    }
  }

  mock_resource "aws_cloudfront_function" {
    defaults = { arn = "arn:aws:cloudfront::123456789012:function/mock" }
  }

  mock_resource "aws_cloudfront_distribution" {
    defaults = { arn = "arn:aws:cloudfront::123456789012:distribution/EMOCK" }
  }

  mock_resource "aws_wafv2_web_acl" {
    defaults = { arn = "arn:aws:wafv2:us-east-1:123456789012:global/webacl/mock/1" }
  }

  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }
}

mock_provider "aws" {
  override_during = plan
  alias           = "server_function"

  mock_resource "aws_iam_role" {
    defaults = { arn = "arn:aws:iam::123456789012:role/mock" }
  }

  mock_resource "aws_iam_policy" {
    defaults = { arn = "arn:aws:iam::123456789012:policy/mock" }
  }

  mock_resource "aws_lambda_function" {
    defaults = {
      arn           = "arn:aws:lambda:us-east-1:123456789012:function:mock"
      qualified_arn = "arn:aws:lambda:us-east-1:123456789012:function:mock:1"
    }
  }

  mock_resource "aws_cloudfront_function" {
    defaults = { arn = "arn:aws:cloudfront::123456789012:function/mock" }
  }

  mock_resource "aws_cloudfront_distribution" {
    defaults = { arn = "arn:aws:cloudfront::123456789012:distribution/EMOCK" }
  }

  mock_resource "aws_wafv2_web_acl" {
    defaults = { arn = "arn:aws:wafv2:us-east-1:123456789012:global/webacl/mock/1" }
  }

  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }
}

mock_provider "aws" {
  override_during = plan
  alias           = "iam"

  mock_resource "aws_iam_role" {
    defaults = { arn = "arn:aws:iam::123456789012:role/mock" }
  }

  mock_resource "aws_iam_policy" {
    defaults = { arn = "arn:aws:iam::123456789012:policy/mock" }
  }

  mock_resource "aws_lambda_function" {
    defaults = {
      arn           = "arn:aws:lambda:us-east-1:123456789012:function:mock"
      qualified_arn = "arn:aws:lambda:us-east-1:123456789012:function:mock:1"
    }
  }

  mock_resource "aws_cloudfront_function" {
    defaults = { arn = "arn:aws:cloudfront::123456789012:function/mock" }
  }

  mock_resource "aws_cloudfront_distribution" {
    defaults = { arn = "arn:aws:cloudfront::123456789012:distribution/EMOCK" }
  }

  mock_resource "aws_wafv2_web_acl" {
    defaults = { arn = "arn:aws:wafv2:us-east-1:123456789012:global/webacl/mock/1" }
  }

  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }
}

mock_provider "aws" {
  override_during = plan
  alias           = "dns"

  mock_resource "aws_iam_role" {
    defaults = { arn = "arn:aws:iam::123456789012:role/mock" }
  }

  mock_resource "aws_iam_policy" {
    defaults = { arn = "arn:aws:iam::123456789012:policy/mock" }
  }

  mock_resource "aws_lambda_function" {
    defaults = {
      arn           = "arn:aws:lambda:us-east-1:123456789012:function:mock"
      qualified_arn = "arn:aws:lambda:us-east-1:123456789012:function:mock:1"
    }
  }

  mock_resource "aws_cloudfront_function" {
    defaults = { arn = "arn:aws:cloudfront::123456789012:function/mock" }
  }

  mock_resource "aws_cloudfront_distribution" {
    defaults = { arn = "arn:aws:cloudfront::123456789012:distribution/EMOCK" }
  }

  mock_resource "aws_wafv2_web_acl" {
    defaults = { arn = "arn:aws:wafv2:us-east-1:123456789012:global/webacl/mock/1" }
  }

  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }
}

mock_provider "aws" {
  override_during = plan
  alias           = "global"

  mock_resource "aws_iam_role" {
    defaults = { arn = "arn:aws:iam::123456789012:role/mock" }
  }

  mock_resource "aws_iam_policy" {
    defaults = { arn = "arn:aws:iam::123456789012:policy/mock" }
  }

  mock_resource "aws_lambda_function" {
    defaults = {
      arn           = "arn:aws:lambda:us-east-1:123456789012:function:mock"
      qualified_arn = "arn:aws:lambda:us-east-1:123456789012:function:mock:1"
    }
  }

  mock_resource "aws_cloudfront_function" {
    defaults = { arn = "arn:aws:cloudfront::123456789012:function/mock" }
  }

  mock_resource "aws_cloudfront_distribution" {
    defaults = { arn = "arn:aws:cloudfront::123456789012:distribution/EMOCK" }
  }

  mock_resource "aws_wafv2_web_acl" {
    defaults = { arn = "arn:aws:wafv2:us-east-1:123456789012:global/webacl/mock/1" }
  }

  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }
}

mock_provider "archive" {}

mock_provider "local" {}

variables {
  folder_path       = "./tests/fixtures/additional-server-function/.open-next"
  open_next_version = "v3.x.x"

  # Mocked data sources return a null id for the managed CloudFront policies,
  # so pass explicit ids instead of relying on the lookups.
  behaviours = {
    server = {
      origin_request_policy_id = "b689b0a8-53d0-40ab-baf2-68738e2966ac"
    }
    image_optimisation = {
      origin_request_policy_id = "b689b0a8-53d0-40ab-baf2-68738e2966ac"
    }
    static_assets = {
      cache_policy_id = "658327ea-f89d-4fab-a63d-7e88639e58f6"
    }
    additional_origins = {
      api = {
        path_overrides = {
          "/api/*" = {
            origin_request_policy_id = "b689b0a8-53d0-40ab-baf2-68738e2966ac"
          }
        }
      }
    }
  }
}

# Everyone needs credentials.
run "basic_auth_without_ip_restrictions" {
  command = plan

  variables {
    waf = {
      deployment        = "CREATE"
      aws_managed_rules = []
      enforce_basic_auth = {
        enabled                 = true
        credentials             = { username = "user", password = "pass", mark_as_sensitive = false }
        ip_address_restrictions = null
      }
    }
  }

  assert {
    condition     = length(one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).not_statement) == 1 && length(one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).and_statement) == 0 && length(one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).or_statement) == 0
    error_message = "Requests without credentials should be blocked"
  }
}

# Every IP set must be checked, as an IP address in any of them does not need credentials.
run "basic_auth_with_1_bypass" {
  command = plan

  variables {
    waf = {
      deployment        = "CREATE"
      aws_managed_rules = []
      enforce_basic_auth = {
        enabled                 = true
        credentials             = { username = "user", password = "pass", mark_as_sensitive = false }
        ip_address_restrictions = [{ action = "BYPASS", arn = "arn:aws:wafv2:us-east-1:123456789012:global/ipset/a/1" }]
      }
    }
  }

  assert {
    condition     = length([for statement in one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).and_statement[0].statement : statement if try(length(statement.not_statement[0].statement[0].byte_match_statement), 0) > 0]) == 1
    error_message = "Requests should be blocked without credentials"
  }

  assert {
    condition     = tolist([for statement in one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).and_statement[0].statement : statement.not_statement[0].statement[0].ip_set_reference_statement[0].arn if length(statement.not_statement[0].statement[0].ip_set_reference_statement) > 0]) == tolist(["arn:aws:wafv2:us-east-1:123456789012:global/ipset/a/1"])
    error_message = "Every IP set should bypass the credentials"
  }

  assert {
    condition     = length(one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).or_statement) == 0
    error_message = "Only one top level statement is allowed"
  }
}

# Every IP set must be checked, as an IP address in any of them does not need credentials.
run "basic_auth_with_3_bypass" {
  command = plan

  variables {
    waf = {
      deployment        = "CREATE"
      aws_managed_rules = []
      enforce_basic_auth = {
        enabled                 = true
        credentials             = { username = "user", password = "pass", mark_as_sensitive = false }
        ip_address_restrictions = [{ action = "BYPASS", arn = "arn:aws:wafv2:us-east-1:123456789012:global/ipset/a/1" }, { action = "BYPASS", arn = "arn:aws:wafv2:us-east-1:123456789012:global/ipset/b/1" }, { action = "BYPASS", arn = "arn:aws:wafv2:us-east-1:123456789012:global/ipset/c/1" }]
      }
    }
  }

  assert {
    condition     = length([for statement in one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).and_statement[0].statement : statement if try(length(statement.not_statement[0].statement[0].byte_match_statement), 0) > 0]) == 1
    error_message = "Requests should be blocked without credentials"
  }

  assert {
    condition     = tolist([for statement in one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).and_statement[0].statement : statement.not_statement[0].statement[0].ip_set_reference_statement[0].arn if length(statement.not_statement[0].statement[0].ip_set_reference_statement) > 0]) == tolist(["arn:aws:wafv2:us-east-1:123456789012:global/ipset/a/1", "arn:aws:wafv2:us-east-1:123456789012:global/ipset/b/1", "arn:aws:wafv2:us-east-1:123456789012:global/ipset/c/1"])
    error_message = "Every IP set should bypass the credentials"
  }

  assert {
    condition     = length(one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).or_statement) == 0
    error_message = "Only one top level statement is allowed"
  }
}

# Blocked IP addresses must not stop everyone else needing credentials.
run "basic_auth_with_block" {
  command = plan

  variables {
    waf = {
      deployment        = "CREATE"
      aws_managed_rules = []
      enforce_basic_auth = {
        enabled                 = true
        credentials             = { username = "user", password = "pass", mark_as_sensitive = false }
        ip_address_restrictions = [{ action = "BLOCK", arn = "arn:aws:wafv2:us-east-1:123456789012:global/ipset/a/1" }]
      }
    }
  }

  assert {
    condition     = tolist([for statement in one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).or_statement[0].statement : statement.ip_set_reference_statement[0].arn if length(statement.ip_set_reference_statement) > 0]) == tolist(["arn:aws:wafv2:us-east-1:123456789012:global/ipset/a/1"])
    error_message = "The IP set should be blocked"
  }

  assert {
    condition     = length([for statement in one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).or_statement[0].statement : statement if try(length(statement.not_statement[0].statement[0].byte_match_statement), 0) > 0]) == 1
    error_message = "Everyone else should need credentials"
  }

  assert {
    condition     = length(one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).and_statement) == 0
    error_message = "Only one top level statement is allowed"
  }
}

# Blocked and bypassed IP addresses can be used together.
run "basic_auth_with_block_and_bypass" {
  command = plan

  variables {
    waf = {
      deployment        = "CREATE"
      aws_managed_rules = []
      enforce_basic_auth = {
        enabled                 = true
        credentials             = { username = "user", password = "pass", mark_as_sensitive = false }
        ip_address_restrictions = [{ action = "BLOCK", arn = "arn:aws:wafv2:us-east-1:123456789012:global/ipset/a/1" }, { action = "BYPASS", arn = "arn:aws:wafv2:us-east-1:123456789012:global/ipset/b/1" }, { action = "BYPASS", arn = "arn:aws:wafv2:us-east-1:123456789012:global/ipset/c/1" }]
      }
    }
  }

  assert {
    condition     = tolist([for statement in one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).or_statement[0].statement : statement.ip_set_reference_statement[0].arn if length(statement.ip_set_reference_statement) > 0]) == tolist(["arn:aws:wafv2:us-east-1:123456789012:global/ipset/a/1"])
    error_message = "The IP set should be blocked"
  }

  assert {
    condition     = length([for statement in one([for statement in one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).or_statement[0].statement : statement.and_statement[0].statement if length(statement.and_statement) > 0]) : statement if try(length(statement.not_statement[0].statement[0].byte_match_statement), 0) > 0]) == 1
    error_message = "Everyone else should need credentials"
  }

  assert {
    condition     = tolist([for statement in one([for statement in one([for rule in module.public_resources[0].waf.rule : rule.statement[0] if rule.name == "basic-auth"]).or_statement[0].statement : statement.and_statement[0].statement if length(statement.and_statement) > 0]) : statement.not_statement[0].statement[0].ip_set_reference_statement[0].arn if length(statement.not_statement[0].statement[0].ip_set_reference_statement) > 0]) == tolist(["arn:aws:wafv2:us-east-1:123456789012:global/ipset/b/1", "arn:aws:wafv2:us-east-1:123456789012:global/ipset/c/1"])
    error_message = "Both IP sets should bypass the credentials"
  }
}
