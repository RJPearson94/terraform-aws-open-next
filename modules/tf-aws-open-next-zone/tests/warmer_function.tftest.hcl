# Plan-only tests: every provider is mocked, so no AWS credentials are needed
# and nothing is created.

mock_provider "aws" {}

mock_provider "aws" {
  alias = "server_function"
}

mock_provider "aws" {
  alias = "iam"
}

mock_provider "aws" {
  alias = "dns"
}

mock_provider "aws" {
  alias = "global"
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

# The aliases must be known before anything has been created, otherwise the first deployment fails.
run "warmer_can_be_enabled_on_a_new_deployment" {
  command = plan

  variables {
    warmer_function = { enabled = true }
  }

  assert {
    condition     = keys(module.warmer_function) == ["nextjs"]
    error_message = "The warmer should be created for the production alias"
  }
}
