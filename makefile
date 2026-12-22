fmt:
	@echo "==> Format Terraform Code"
	terraform fmt -recursive

test:
	@echo "==> Test Terraform Code"
	terraform -chdir=modules/tf-aws-open-next-zone init -backend=false -input=false
	# Only run committed tests, as local integration tests deploy real AWS resources
	terraform -chdir=modules/tf-aws-open-next-zone test $(addprefix -filter=,$(shell git -C modules/tf-aws-open-next-zone ls-files "tests/*.tftest.hcl"))

.PHONY: fmt test
