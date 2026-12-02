# kiri-compose

Oh My Zsh plugin for [Kiri](https://github.com/libracoder/kiri) (`kiri compose` and `kiri` CLI), modeled after the official `docker-compose` plugin.

It provides:

- `kc*` aliases for `kiri compose` (mirroring `docker-compose`'s `dc*` aliases so both plugins can be enabled together without conflicts)
- Full Zsh completion for `kiri compose` (Compose v5 flags and service completion that avoids waking a sleeping Kiri VM unnecessarily)
- Full Zsh completion for the `kiri` CLI (`engine`, `k8s`, `machine`, `share`, `domains`, `forge`, `builder`, `scan`, `diag`, `usb`, `vm`, `import`, etc.), delegating `kiri compose` to `_kiri-compose` and Docker-compatible subcommands to `_docker --context kiri`

## Installation

1. Clone this repository into your Oh My Zsh `custom/plugins` directory:

```zsh
git clone https://github.com/emamut/kiri-compose ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/kiri-compose
```

2. Add `kiri-compose` to the `plugins` array in your `~/.zshrc`:

```zsh
plugins=(... kiri-compose)
```

3. Reload your shell:

```zsh
exec zsh
```

> [!NOTE]
> The plugin automatically chooses `kiri compose` when `kiri` is installed (including `~/.kiri/bin/kiri` and `/Applications/Kiri.app/Contents/MacOS/kiri`), and falls back to `docker --context kiri compose` otherwise. Both always target Kiri regardless of the active `docker context`.

## Aliases

| Alias       | Command                             | Description                                                                        |
|-------------|-------------------------------------|------------------------------------------------------------------------------------|
| `kco`       | `kiri compose`                      | Kiri Compose main command                                                          |
| `kcb`       | `kiri compose build`                | Build or rebuild services                                                          |
| `kcc`       | `kiri compose config`               | Parse, resolve and render compose file in canonical format                         |
| `kce`       | `kiri compose exec`                 | Execute a command inside a running container                                       |
| `kcps`      | `kiri compose ps`                   | List containers                                                                    |
| `kcrestart` | `kiri compose restart`              | Restart service containers                                                         |
| `kcrm`      | `kiri compose rm`                   | Remove stopped service containers                                                  |
| `kcr`       | `kiri compose run`                  | Run a one-off command on a service                                                 |
| `kcstop`    | `kiri compose stop`                 | Stop services                                                                      |
| `kcup`      | `kiri compose up`                   | Build, (re)create, start, and attach to containers                                 |
| `kcupb`     | `kiri compose up --build`           | Same as `kcup`, but build images before starting containers                        |
| `kcupd`     | `kiri compose up -d`                | Same as `kcup`, but run containers in the background                               |
| `kcupdb`    | `kiri compose up -d --build`        | Same as `kcup`, but build images and start in the background                       |
| `kcupw`     | `kiri compose up --watch`           | Watch source code and rebuild/refresh containers on file changes                   |
| `kcupwb`    | `kiri compose up --watch --build`   | Same as `kcupw`, but build images before starting containers                       |
| `kcdn`      | `kiri compose down`                 | Stop and remove containers and networks                                            |
| `kcl`       | `kiri compose logs`                 | Show logs of containers                                                            |
| `kclf`      | `kiri compose logs -f`              | Show logs and follow output                                                        |
| `kclF`      | `kiri compose logs -f --tail 0`     | Follow only new log output                                                         |
| `kcpull`    | `kiri compose pull`                 | Pull service images                                                                |
| `kcstart`   | `kiri compose start`                | Start existing containers                                                          |
| `kck`       | `kiri compose kill`                 | Force stop service containers                                                      |
| `kcv`       | `kiri compose version`              | Show Docker Compose version information                                            |
| `kcsts`     | `kiri compose stats`                | Display live container resource usage statistics                                   |
| `kci`       | `kiri compose images`               | List images used by created containers                                             |

> [!TIP]
> On macOS, `kcc` shadows `/usr/bin/kcc` (Kerberos credential cache switcher). If you need the system binary, invoke `/usr/bin/kcc` or `command kcc`.

## Kiri Compose Notes

- Compose services are automatically reachable on macOS via `http://<service>.<project>.kiri.localhost` (and `http://<service>.<project>.kiri.local` / `https://<service>.<project>.kiri.local` when local domains are enabled).
- Service completion (`kcup <TAB>`, `kcl <TAB>`, etc.) reads your local `compose.yaml` / `docker-compose.yml` with `config --services`, and runtime completions (`kce <TAB>`, `kcstop <TAB>`, `kcrm <TAB>`) check `kiri engine status --json` first so tab-completing never wakes a sleeping VM or starts a stopped engine when no containers exist.
