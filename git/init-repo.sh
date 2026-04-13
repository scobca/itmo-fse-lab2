#!/bin/bash

# Create repository folder
REPO_DIR="repository"
rm -rf "$REPO_DIR"
mkdir "$REPO_DIR"
cd "$REPO_DIR" || exit 1

# Initialize git repo
git init
git config core.hooksPath ../hooks

# Set new user for feature actions
bash ../set-user.sh "User1"

# Create commit
cp -r ../../output/commit0/* .
git add .
git commit -m "r0: Initial commit" --no-gpg-sign

bash ../main.sh