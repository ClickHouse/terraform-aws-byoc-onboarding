plugin "terraform" {
  enabled = true
  preset  = "recommended"
  version = "0.17.0"
  source  = "github.com/terraform-linters/tflint-ruleset-terraform"
}

plugin "aws" {
  enabled = true
  version = "0.50.0"
  source  = "github.com/terraform-linters/tflint-ruleset-aws"
}

# The *.tf files are generated and overwritten on every sync, so these two style
# rules must be fixed in the generator, not here.
rule "terraform_deprecated_interpolation" {
  enabled = false
}

rule "terraform_deprecated_index" {
  enabled = false
}
