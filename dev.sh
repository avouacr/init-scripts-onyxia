#!/bin/bash
set -e

curl -fsSL https://claude.ai/install.sh | bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc

git clone https://$GIT_PERSONAL_ACCESS_TOKEN@github.com/ensae-reproductibilite/website.git
git clone https://$GIT_PERSONAL_ACCESS_TOKEN@github.com/ensae-reproductibilite/slides.git
git clone https://$GIT_PERSONAL_ACCESS_TOKEN@github.com/ensae-reproductibilite/application.git
git clone https://$GIT_PERSONAL_ACCESS_TOKEN@github.com/ensae-reproductibilite/application-correction-admin.git
git clone https://$GIT_PERSONAL_ACCESS_TOKEN@github.com/ensae-reproductibilite/application-deployment.git
git clone https://$GIT_PERSONAL_ACCESS_TOKEN@github.com/InseeFrLab/images-datascience.git
