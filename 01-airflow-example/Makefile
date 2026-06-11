.ONESHELL:
.SHELL := /usr/bin/bash
.PHONY: apply destroy-backend destroy destroy-target plan-destroy plan plan-target prep
CURRENT_FOLDER=$(shell basename "$$(pwd)")
BOLD=$(shell tput bold)
RED=$(shell tput setaf 1)
GREEN=$(shell tput setaf 2)
YELLOW=$(shell tput setaf 3)
RESET=$(shell tput sgr0)
VARS="variables.tf"
INPUTS="main.tf"
OUTPUTS="outputs.tf"
PROVIDERS="providers.tf"
TFVARS="terraform.tfvars"
TAGS="common_tags.tf"
VER="versions.tf"
LOCALS="locals.tf"
AGENT=TF_APPEND_USER_AGENT="terraform/omni"

help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'


tfswitch:
	@echo "${GREEN}Switching Terraform version${RESET}"
	@`which tfswitch`

set-env:
	@if [ ! -f "$(VARS)" ]; then \
        	echo "$(BOLD)$(RED)Could not find variables file: $(VARS)$(RESET)"; \
        	exit 1; \
	 fi
	@if [ ! -f "$(TFVARS)" ]; then \
        	echo "$(BOLD)$(RED)Could not find terraform.tfvars file: $(TFVARS)$(RESET)"; \
        	exit 1; \
	 fi
	@if [ ! -f "$(INPUTS)" ]; then \
        	echo "$(BOLD)$(RED)Could not find main file: $(INPUTS)$(RESET)"; \
        	exit 1; \
	 fi
	@if [ ! -f "$(OUTPUTS)" ]; then \
        	echo "$(BOLD)$(RED)Could not find outputs file: $(OUTPUTS)$(RESET)"; \
        	exit 1; \
	 fi
	@if [ ! -f "$(PROVIDERS)" ]; then \
        	echo "$(BOLD)$(RED)Could not find providers file: $(PROVIDERS)$(RESET)"; \
        	exit 1; \
	 fi
	@if [ ! -f "$(TAGS)" ]; then \
        	echo "$(BOLD)$(RED)Could not find common_tags.tf file: $(TAGS)$(RESET)"; \
        	exit 1; \
	 fi
	@if [ ! -f "$(VER)" ]; then \
        	echo "$(BOLD)$(RED)Could not find versions file: $(VER)$(RESET)"; \
        	exit 1; \
	 fi
	@if [ ! -f "$(LOCALS)" ]; then \
        	echo "$(BOLD)$(RED)Could not find locals.tf file: $(LOCALS)$(RESET)"; \
        	exit 1; \
 	 fi

prep: tfswitch set-env ensure_pre_commit ## Configure the tfstate backend, update any modules
	@echo "$(BOLD)Configuring the terraform backend$(RESET)"
	@$(AGENT) terraform init

reconf: tfswitch ## Re-initialize, reconfigure terraform configuration
	@$(AGENT) terraform init \
        	-reconfigure

migrate: tfswitch ## Migrate terraform state
	@$(AGENT) terraform init \
        	-migrate-state

upgrade: tfswitch ## Upgrade terraform provider to the latest version
	@$(AGENT) terraform init -upgrade

init: tfswitch ## Initialize terraform w/ reinitializing backend
	@$(AGENT) terraform init

fmt: ## Rewrites all Terraform configuration files to a canonical format.
	@terraform fmt \
        	-write=true \
        	-recursive

# https://github.com/terraform-linters/tflint
tflint: ## Check for possible errors, best practices, etc in current directory!
	@tflint

# https://github.com/liamg/tfsec
tfsec: ## Static analysis of your terraform templates to spot potential security issues.
	@tfsec .

docs: ## Generate README.md for a module
	@pre-commit run --files *

plan: init ## Show what terraform thinks it will do
	@$(AGENT) terraform plan

apply: init ## Apply changes without prompt confirmation
	@$(AGENT) terraform apply

output: init ## Show terraform output
	@terraform output

destroy: init ## Destroy the things
	@$(AGENT) terraform destroy

update: init ## Download and update the modules in the root module
	@$(AGENT) terraform get -update=true

validate: init ## Validate the code and skip the backend validation
	@terraform validate -backend=false

refresh-only-plan: init ## Review proposed changes to the state file
	@$(AGENT) terraform plan -refresh-only

readme: ## Rebuild README.md
	@pre-commit run --files terraform_docs


clean:
	@rm -rf .terraform
	@rm -f .terraform/terraform.tfstate


# .PHONY: ensure_pre_commit
ensure_pre_commit: .git/hooks/pre-commit ## Ensure pre-commit is installed
.git/hooks/pre-commit: $(which pre-commit)
	@pre-commit install
	@pre-commit install-hooks

# .PHONY: pre_commit_tests
pre_commit_tests: ensure_pre_commit ## Run pre-commit tests
	@pre-commit run --files *

# .PHONY: test
test: pre_commit_tests
