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
  deployment        = "SHARED_DISTRIBUTION"

  # The module's local-exec scripts call the AWS CLI; run them as no-ops.
  scripts = { interpreter = "true" }

  # Mocked data sources return a null id for the managed CloudFront policies,
  # so pass explicit ids instead of relying on the lookups.
  behaviours = {
    static_assets      = { cache_policy_id = "mock", origin_request_policy_id = "mock" }
    server             = { cache_policy_id = "mock", origin_request_policy_id = "mock" }
    image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock" }
    additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock" } }
  }

  zones = [
    { root = true, name = "home", folder_path = "./tests/fixtures/.open-next" },
    { root = false, name = "docs", folder_path = "./tests/fixtures/.open-next" }
  ]
}

# Top level keys do not include the path of the zone, so they match in every zone.
run "prefixes_top_level_keys_by_default" {
  command = plan

  variables {
    behaviours = {
      static_assets      = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/_next/*" = { compress = false } } }
      server             = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/_next/data/*" = { compress = false } } }
      image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/_next/image*" = { compress = false } } }
      additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/api/*" = { compress = false } } } }
    }
  }

  assert {
    condition     = toset([for behaviour in module.public_resources[0].distribution.ordered_cache_behavior : behaviour.path_pattern if behaviour.compress == false]) == toset(["/_next/*", "/_next/data/*", "/_next/image*", "/api/*", "/docs/_next/*", "/docs/_next/data/*", "/docs/_next/image*", "/docs/api/*"])
    error_message = "Overrides should apply to both zones"
  }

  assert {
    condition     = toset([for behaviour in module.public_resources[0].distribution.ordered_cache_behavior : behaviour.path_pattern if anytrue([for association in behaviour.lambda_function_association : association.event_type == "origin-request"])]) == toset(["/api/*", "/docs/api/*", "/docs/edge/*", "/edge/*"])
    error_message = "Edge functions should be attached in both zones"
  }
}

# Keys must be the full path, so these only match in the root zone.
run "does_not_prefix_top_level_keys_when_disabled" {
  command = plan

  variables {
    prefix_path_overrides = false
    behaviours = {
      static_assets      = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/_next/*" = { compress = false } } }
      server             = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/_next/data/*" = { compress = false } } }
      image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/_next/image*" = { compress = false } } }
      additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/api/*" = { compress = false } } } }
    }
  }

  assert {
    condition     = toset([for behaviour in module.public_resources[0].distribution.ordered_cache_behavior : behaviour.path_pattern if behaviour.compress == false]) == toset(["/_next/*", "/_next/data/*", "/_next/image*", "/api/*"])
    error_message = "Overrides should only apply to the root zone"
  }
}

# Full paths match when prefixing is disabled.
run "matches_full_paths_when_disabled" {
  command = plan

  variables {
    prefix_path_overrides = false
    behaviours = {
      static_assets      = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/docs/_next/*" = { compress = false } } }
      server             = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/docs/_next/data/*" = { compress = false } } }
      image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/docs/_next/image*" = { compress = false } } }
      additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/docs/api/*" = { compress = false } } } }
    }
  }

  assert {
    condition     = toset([for behaviour in module.public_resources[0].distribution.ordered_cache_behavior : behaviour.path_pattern if behaviour.compress == false]) == toset(["/docs/_next/*", "/docs/_next/data/*", "/docs/_next/image*", "/docs/api/*"])
    error_message = "Overrides should only apply to the docs zone"
  }
}

# Keys that already include the path of the zone are not prefixed again.
run "does_not_prefix_full_paths_twice" {
  command = plan

  variables {
    behaviours = {
      static_assets      = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/docs/_next/*" = { compress = false } } }
      server             = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/docs/_next/data/*" = { compress = false } } }
      image_optimisation = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/docs/_next/image*" = { compress = false } } }
      additional_origins = { api = { cache_policy_id = "mock", origin_request_policy_id = "mock", path_overrides = { "/docs/api/*" = { compress = false } } } }
    }
  }

  assert {
    condition     = toset([for behaviour in module.public_resources[0].distribution.ordered_cache_behavior : behaviour.path_pattern if behaviour.compress == false]) == toset(["/docs/_next/*", "/docs/_next/data/*", "/docs/_next/image*", "/docs/api/*"])
    error_message = "Overrides should only apply to the docs zone"
  }
}

# Overrides on a zone only apply to that zone.
run "prefixes_zone_keys_by_default" {
  command = plan

  variables {
    zones = [
      { root = true, name = "home", folder_path = "./tests/fixtures/.open-next" },
      { root = false, name = "docs", folder_path = "./tests/fixtures/.open-next", behaviours = {
        static_assets      = { path_overrides = { "/_next/*" = { compress = false } } }
        server             = { path_overrides = { "/_next/data/*" = { compress = false } } }
        image_optimisation = { path_overrides = { "/_next/image*" = { compress = false } } }
        additional_origins = { api = { path_overrides = { "/api/*" = { compress = false } } } }
      } }
    ]
  }

  assert {
    condition     = toset([for behaviour in module.public_resources[0].distribution.ordered_cache_behavior : behaviour.path_pattern if behaviour.compress == false]) == toset(["/docs/_next/*", "/docs/_next/data/*", "/docs/_next/image*", "/docs/api/*"])
    error_message = "Overrides should only apply to the docs zone"
  }
}

# The root zone does not have a path, so its keys are unchanged.
run "does_not_prefix_root_zone_keys" {
  command = plan

  variables {
    zones = [
      { root = true, name = "home", folder_path = "./tests/fixtures/.open-next", behaviours = {
        static_assets      = { path_overrides = { "/_next/*" = { compress = false } } }
        server             = { path_overrides = { "/_next/data/*" = { compress = false } } }
        image_optimisation = { path_overrides = { "/_next/image*" = { compress = false } } }
        additional_origins = { api = { path_overrides = { "/api/*" = { compress = false } } } }
      } },
      { root = false, name = "docs", folder_path = "./tests/fixtures/.open-next" }
    ]
  }

  assert {
    condition     = toset([for behaviour in module.public_resources[0].distribution.ordered_cache_behavior : behaviour.path_pattern if behaviour.compress == false]) == toset(["/_next/*", "/_next/data/*", "/_next/image*", "/api/*"])
    error_message = "Overrides should only apply to the root zone"
  }
}

# A zone uses the top level value when it does not set its own.
run "zone_inherits_top_level_value" {
  command = plan

  variables {
    prefix_path_overrides = false
    zones = [
      { root = true, name = "home", folder_path = "./tests/fixtures/.open-next" },
      { root = false, name = "docs", folder_path = "./tests/fixtures/.open-next", behaviours = {
        static_assets      = { path_overrides = { "/_next/*" = { compress = false } } }
        server             = { path_overrides = { "/_next/data/*" = { compress = false } } }
        image_optimisation = { path_overrides = { "/_next/image*" = { compress = false } } }
        additional_origins = { api = { path_overrides = { "/api/*" = { compress = false } } } }
      } }
    ]
  }

  assert {
    condition     = toset([for behaviour in module.public_resources[0].distribution.ordered_cache_behavior : behaviour.path_pattern if behaviour.compress == false]) == toset([])
    error_message = "Keys without the path of the zone should not match"
  }
}

# The value on a zone wins over the top level value.
run "zone_value_wins" {
  command = plan

  variables {
    prefix_path_overrides = false
    zones = [
      { root = true, name = "home", folder_path = "./tests/fixtures/.open-next" },
      { root = false, name = "docs", folder_path = "./tests/fixtures/.open-next", prefix_path_overrides = true, behaviours = {
        static_assets      = { path_overrides = { "/_next/*" = { compress = false } } }
        server             = { path_overrides = { "/_next/data/*" = { compress = false } } }
        image_optimisation = { path_overrides = { "/_next/image*" = { compress = false } } }
        additional_origins = { api = { path_overrides = { "/api/*" = { compress = false } } } }
      } }
    ]
  }

  assert {
    condition     = toset([for behaviour in module.public_resources[0].distribution.ordered_cache_behavior : behaviour.path_pattern if behaviour.compress == false]) == toset(["/docs/_next/*", "/docs/_next/data/*", "/docs/_next/image*", "/docs/api/*"])
    error_message = "Overrides should apply to the docs zone"
  }
}

# Edge function paths are generated by the module, so they are attached whatever the setting is.
run "always_attaches_edge_functions" {
  command = plan

  variables {
    prefix_path_overrides = false
  }

  assert {
    condition     = toset([for behaviour in module.public_resources[0].distribution.ordered_cache_behavior : behaviour.path_pattern if anytrue([for association in behaviour.lambda_function_association : association.event_type == "origin-request"])]) == toset(["/api/*", "/docs/api/*", "/docs/edge/*", "/edge/*"])
    error_message = "Edge functions should be attached in both zones"
  }
}
