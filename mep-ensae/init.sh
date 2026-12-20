#!/bin/bash
set -e

# Install and configure Vibe
git clone https://github.com/avouacr/init-scripts-onyxia.git
./init-scripts-onyxia/mistral/install-vibe-cli.sh
cp init-scripts-onyxia/mep-ensae/AGENTS.md .

# Clone course repositories
git clone https://github.com/ensae-reproductibilite/website.git
git clone https://github.com/ensae-reproductibilite/application.git
git clone https://github.com/ensae-reproductibilite/application-deployment.git
git clone https://github.com/ensae-reproductibilite/application-correction-admin.git
