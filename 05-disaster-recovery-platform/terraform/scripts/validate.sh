#!/usr/bin/env bash
set -euo pipefail

terraform_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"

for provider in aws azure gcp; do
  printf 'Validating %s\n' "$provider"
  (
    cd -- "$terraform_root/$provider"
    terraform fmt -check -recursive
    terraform init -backend=false -input=false
    terraform validate
  )
done
