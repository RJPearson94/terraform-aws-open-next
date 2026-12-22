# The CloudFront behaviours depend on values that are only known after an apply,
# so provide the mocked values at plan time. This needs Terraform 1.11 or later.
mock_provider "aws" {
  override_during = plan

  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }

  # Read back by tf-aws-open-next-aliases to pick the production/staging alias.
  mock_data "aws_ssm_parameter" {
    defaults = { insecure_value = "{\"production\":\"nextjs\",\"staging\":null}" }
  }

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
}

mock_provider "aws" {
  alias           = "server_function"
  override_during = plan

  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }

  # Read back by tf-aws-open-next-aliases to pick the production/staging alias.
  mock_data "aws_ssm_parameter" {
    defaults = { insecure_value = "{\"production\":\"nextjs\",\"staging\":null}" }
  }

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
}

mock_provider "aws" {
  alias           = "iam"
  override_during = plan

  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }

  # Read back by tf-aws-open-next-aliases to pick the production/staging alias.
  mock_data "aws_ssm_parameter" {
    defaults = { insecure_value = "{\"production\":\"nextjs\",\"staging\":null}" }
  }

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
}

mock_provider "aws" {
  alias           = "dns"
  override_during = plan

  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }

  # Read back by tf-aws-open-next-aliases to pick the production/staging alias.
  mock_data "aws_ssm_parameter" {
    defaults = { insecure_value = "{\"production\":\"nextjs\",\"staging\":null}" }
  }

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
}

mock_provider "aws" {
  alias           = "global"
  override_during = plan

  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }

  # Read back by tf-aws-open-next-aliases to pick the production/staging alias.
  mock_data "aws_ssm_parameter" {
    defaults = { insecure_value = "{\"production\":\"nextjs\",\"staging\":null}" }
  }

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
}

mock_provider "archive" {}
mock_provider "local" {}

variables {
  open_next_version = "v3.x.x"

  # The module's local-exec scripts call the AWS CLI; run them as no-ops.
  scripts = { interpreter = "true" }

  zones = [
    { root = true, name = "home", folder_path = "./tests/fixtures/.open-next" },
    { root = false, name = "docs", folder_path = "./tests/fixtures/.open-next" }
  ]
}

# Zones use the top level behaviours when they do not set their own.
run "independent_zones_use_top_level_behaviours" {
  command = plan

  variables {
    deployment = "INDEPENDENT_ZONES"
    behaviours = { static_assets = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, server = { cache_policy_id = "mock", origin_request_policy_id = "mock", paths = ["/top/*", "*"] }, image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock" } } }
  }

  assert {
    condition     = tolist(module.website_zone["home"].behaviours.server.paths) == tolist(["/top/*", "*"]) && tolist(module.website_zone["docs"].behaviours.server.paths) == tolist(["/top/*", "*"])
    error_message = "Both zones should use the top level paths"
  }
}

# The behaviours of a zone replace the top level behaviours for that zone.
run "independent_zones_use_their_own_behaviours" {
  command = plan

  variables {
    deployment = "INDEPENDENT_ZONES"
    behaviours = { static_assets = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, server = { cache_policy_id = "mock", origin_request_policy_id = "mock", paths = ["/top/*", "*"] }, image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock" } } }
    zones = [
      { root = true, name = "home", folder_path = "./tests/fixtures/.open-next" },
      { root = false, name = "docs", folder_path = "./tests/fixtures/.open-next", behaviours = { static_assets = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, server = { cache_policy_id = "mock", origin_request_policy_id = "mock", paths = ["/zone/*", "*"] }, image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock" } } } }
    ]
  }

  assert {
    condition     = tolist(module.website_zone["home"].behaviours.server.paths) == tolist(["/top/*", "*"]) && tolist(module.website_zone["docs"].behaviours.server.paths) == tolist(["/zone/*", "*"])
    error_message = "Only the docs zone should use its own paths"
  }
}

# Zones use the top level behaviours when they do not set their own.
run "shared_zones_use_top_level_behaviours" {
  command = plan

  variables {
    deployment = "SHARED_DISTRIBUTION"
    behaviours = { static_assets = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, server = { cache_policy_id = "mock", origin_request_policy_id = "mock", paths = ["/top/*", "*"] }, image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock" } } }
  }

  assert {
    condition     = tolist(module.website_zone["home"].behaviours.server.paths) == tolist(["/top/*", "*"]) && tolist(module.website_zone["docs"].behaviours.server.paths) == tolist(["/top/*", "*"])
    error_message = "Both zones should use the top level paths"
  }
}

# The behaviours of a zone replace the top level behaviours for that zone.
run "shared_zones_use_their_own_behaviours" {
  command = plan

  variables {
    deployment = "SHARED_DISTRIBUTION"
    behaviours = { static_assets = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, server = { cache_policy_id = "mock", origin_request_policy_id = "mock", paths = ["/top/*", "*"] }, image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock" } } }
    zones = [
      { root = true, name = "home", folder_path = "./tests/fixtures/.open-next" },
      { root = false, name = "docs", folder_path = "./tests/fixtures/.open-next", behaviours = { static_assets = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, server = { cache_policy_id = "mock", origin_request_policy_id = "mock", paths = ["/zone/*", "*"] }, image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock" }, additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock" } } } }
    ]
  }

  assert {
    condition     = tolist(module.website_zone["home"].behaviours.server.paths) == tolist(["/top/*", "*"]) && tolist(module.website_zone["docs"].behaviours.server.paths) == tolist(["/zone/*", "*"])
    error_message = "Only the docs zone should use its own paths"
  }
}
