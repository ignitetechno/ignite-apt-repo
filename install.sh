#!/bin/bash
set -e
REPO_HOST="ignitetechno.github.io"
REPO_PATH="ignite-apt-repo"

curl -fsSL "https://${REPO_HOST}/${REPO_PATH}/ignite-key.gpg" | sudo gpg --batch --yes --dearmor -o /usr/share/keyrings/ignite-panel.gpg
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/ignite-panel.gpg] https://${REPO_HOST}/${REPO_PATH} ./" | sudo tee /etc/apt/sources.list.d/ignite-panel.list > /dev/null
sudo apt update && sudo apt install -y ignite-panel
