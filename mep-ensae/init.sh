#!/bin/bash
set -e

# Install and configure Vibe
git clone https://github.com/avouacr/init-scripts-onyxia.git
./init-scripts-onyxia/mistral/install-vibe-cli.sh
cp init-scripts-onyxia/mep-ensae/AGENTS.md .

# Temporary fix to map commits to proper GitHub account
git config --global user.email "$MAIL"

# Clone course repositories
git clone https://github.com/ensae-reproductibilite/website.git
git clone https://github.com/ensae-reproductibilite/application.git
git clone https://github.com/ensae-reproductibilite/application-deployment.git
git clone https://github.com/ensae-reproductibilite/application-correction-admin.git
