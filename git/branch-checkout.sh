#!/bin/bash

branch_name="${1:-}"
is_new="${2:-0}"

# Checkout to new branch
if [[ "${is_new}" -eq 1 ]]; then
  git checkout -b "${branch_name}"
else
  git checkout "${branch_name}"
fi