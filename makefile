fmt:
	@echo "==> Format Terraform Code"
	terraform fmt -recursive

test:
	echo "==> Test Terraform Code"
	# Only run committed tests, as local integration tests deploy real AWS resources
	for module in zone multi-zone; do \
		dir=modules/tf-aws-open-next-$$module; \
		filters=$$(git -C $$dir ls-files "tests/*.tftest.hcl" | sed "s/^/-filter=/"); \
		if [ -z "$$filters" ]; then echo "No committed tests found in $$dir"; exit 1; fi; \
		terraform -chdir=$$dir init -backend=false -input=false || exit 1; \
		terraform -chdir=$$dir test $$filters || exit 1; \
	done

.PHONY: fmt test
