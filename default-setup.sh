#!/bin/bash

# Enter your data into brackets for fast setup
username="${1:-""}"
email="${2:-""}"

git config user.name "${username}"
git config user.email "${email}"

echo "Username set: ${username}"
echo "Email set: ${email}"
