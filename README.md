# codex-setup

Copier-шаблон для добавления базового Codex-friendly devcontainer в существующие проекты.

## Использование

Из корня целевого проекта:

```bash
copier copy /path/to/codex-setup .
```

Пока шаблон задает один вопрос:

- `project_name` — имя проекта для заголовка devcontainer и префикса Docker named volumes.

Локальный пример:

```bash
copier copy /workspaces/my-server-kit/codex-setup .
```

На выходе появятся:

```text
.devcontainer/
.codex/
```

## Что внутри

- Ubuntu-based devcontainer.
- GitHub CLI через devcontainer feature.
- Node.js LTS через devcontainer feature.
- Codex CLI, установленный через `npm` в `post-create.sh`.
- `uv`, `yq`, `jq`, `shellcheck`, Python и базовые CLI-инструменты.
- Отдельный Docker named volume для `/home/vscode/.codex`.

## Security model

Шаблон по умолчанию не mount-ит host secrets:

- `~/.ssh`
- host `~/.codex`
- GitHub auth
- private keys secret-manager-ов
- Docker socket

Machine-local auth и секреты остаются на host или в container-local volumes.
