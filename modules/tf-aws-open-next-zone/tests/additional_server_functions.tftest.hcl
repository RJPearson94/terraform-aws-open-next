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

# Overriding an unrelated setting used to reset backend_deployment_type to
# REGIONAL_LAMBDA, making the function URL public.
run "override_keeps_the_default_backend_deployment_type" {
  command = plan

  variables {
    additional_server_functions = {
      backend_deployment_type = "REGIONAL_LAMBDA_WITH_OAC"
      function_overrides = {
        api = {
          memory_size = 2048
        }
      }
    }
  }

  assert {
    condition     = output.zone_config.origins["api"].auth == "OAC"
    error_message = "Expected the api function to keep using OAC"
  }

  assert {
    condition     = length(aws_lambda_permission.additional_server_function_url_permission) == 2 && length(aws_lambda_permission.additional_server_function_invoke_permission) == 2
    error_message = "Expected CloudFront to be granted access to both aliases of the api function"
  }
}

run "override_can_change_the_backend_deployment_type" {
  command = plan

  variables {
    additional_server_functions = {
      backend_deployment_type = "REGIONAL_LAMBDA_WITH_OAC"
      function_overrides = {
        api = {
          backend_deployment_type = "REGIONAL_LAMBDA_WITH_AUTH_LAMBDA"
        }
      }
    }
  }

  assert {
    condition     = output.zone_config.origins["api"].auth == "AUTH_LAMBDA"
    error_message = "Expected the api function to use the overridden backend deployment type"
  }

  assert {
    condition     = length(aws_lambda_permission.additional_server_function_url_permission) == 0
    error_message = "Expected no CloudFront permissions for the api function"
  }
}
