# Dev Container

Контейнер содержит Ansible, SOPS/age, GitHub CLI, Node.js и Codex CLI.

По умолчанию контейнер не mount-ит `~/.ssh`, host `~/.codex`, `~/.config/gh` или SOPS age key.
Это намеренно: SOPS private key является master secret и остается на host.

Project-level настройки Codex лежат в `.codex/config.toml`. User-level auth, provider settings,
history и локальные MCP credentials остаются вне репозитория в container-local `/home/vscode/.codex`.
Этот путь хранится в Docker named volume `vpn-kit-codex-home`, поэтому не дает доступ к host `~/.codex`.

Перед SOPS-операциями проверь на host:

```bash
test -f ~/.config/sops/age/keys.txt
```

SOPS-файлы создаются и редактируются на host, а внутри контейнера остаются только зашифрованные файлы из репозитория. GitHub Actions тоже не получает отдельные deploy, monitoring или Cloudflare secrets: в repository secrets должен остаться только `SOPS_AGE_KEY`.
Docker socket хоста не пробрасывается. Docker/Compose проверки и restore-тесты запускай на host или в отдельном явно разрешенном окружении.

Для ускорения rebuild используются Docker named volumes:

```text
vpn-kit-apt-archives
vpn-kit-apt-lists
vpn-kit-pipx
vpn-kit-uv-cache
vpn-kit-pip-cache
vpn-kit-npm-cache
vpn-kit-ansible-collections
vpn-kit-vscode-extensions
vpn-kit-codex-home
```

Это не bind mount-ы из home directory, поэтому они не дают контейнеру доступ к host secrets.
После первого запуска Codex внутри контейнера нужно авторизовать отдельно; auth сохранится в volume.

После открытия в VS Code можно запускать:

```bash
cd infra
ansible-playbook -i production/hosts.yml playbooks/check.yml
codex
```
