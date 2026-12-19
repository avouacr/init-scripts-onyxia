#!/bin/bash
set -e

# Install and configure Claude
git clone https://github.com/avouacr/init-scripts-onyxia.git
./init-scripts-onyxia/claude/install-claude-code.sh
cp init-scripts-onyxia/mep-ensae/AGENTS.md .

# Clone course repositories
git clone https://github.com/ensae-reproductibilite/website.git
git clone https://github.com/ensae-reproductibilite/application.git
git clone https://github.com/ensae-reproductibilite/application-deployment.git
git clone https://github.com/ensae-reproductibilite/application-correction-admin.git
git clone https://github.com/ensae-reproductibilite/.github.git
