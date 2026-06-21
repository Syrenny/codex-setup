#!/usr/bin/env bash
set -euo pipefail

if [[ -n "${NVM_DIR:-}" && -s "${NVM_DIR}/nvm.sh" ]]; then
  # The Node feature installs Node via nvm, which is not loaded in non-interactive shells.
  # shellcheck disable=SC1091
  . "${NVM_DIR}/nvm.sh"
fi

node --version
npm --version

sudo -E pipx install --force "ansible-core~=2.17.0"
sudo -E pipx inject ansible-core docker requests
sudo chmod -R a+rX /opt/pipx

sudo env PATH="${PATH}" npm install -g @openai/codex

ansible-galaxy collection install -r infra/requirements.yml

workspace_folder="$(git rev-parse --show-toplevel)"
git config --global --add safe.directory "${workspace_folder}"
