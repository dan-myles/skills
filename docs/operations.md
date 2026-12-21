# Operating the loadout

How machines apply this loadout and where each agent gets its skills.

This repository is Dan's [loadout](https://github.com/dan-myles/loadout), the source his machines apply with the loadout CLI. The manifests declare skills, enabled agents, programs, and MCP servers. The deployment source is `main`; editing this checkout does not apply a machine.

## Profiles and layout

Skill sources live in `skills/<name>`, following [the starter loadout](https://github.com/dan-myles/loadout/tree/main/examples/starter).

- `loadout.toml` shares four skills and the `executor` MCP with Claude and Codex. It also sets up Zsh on macOS and Linux.
- `tags/development.toml` adds Cooper and development programs.

Machines choose a profile locally; no machine needs registering by name.

| Machine | Local profile |
| --- | --- |
| Paperclip | development |
| Stapler | development |
| MacBook Pro | none, base only |

## Agent destinations

| Loadout agent | Skill destination | T3 driver |
| --- | --- | --- |
| `claude` | `~/.claude/skills` or `$CLAUDE_CONFIG_DIR/skills` | `claudeAgent` |
| `codex` | `~/.agents/skills` | `codex` |

T3 Code uses the Claude and Codex adapters. T3 provider instances with custom homes need their own pickup check.

Capy has no user-level skills folder, so loadout doesn't declare it. Capy threads get every skill in `skills/` from Dan's personal Capy Drive, which [personal-capy-sync](../skills/personal-capy-sync/SKILL.md) mirrors from `main`: push, then run `$personal-capy-sync` in a Capy thread. `ketchup` and `unslop` stay in the GameStock org Drive instead.

## Personal skills and services

The `executor` MCP uses <https://mcp.executor.sh/mcp> for all enabled agents. Sign in to Executor separately in each client. The automatic [executor skill](../skills/executor/SKILL.md) tells every agent that its services come through Executor (`executor` for personal accounts, `executor-work` for work) and how to search, call, and resume its tools.

The automatic [personal-messaging skill](../skills/personal-messaging/SKILL.md) keeps messages to other people concise and needs Dan's instruction before sending.

## Agent tools

The development profile declares Claude Code, Codex, T3 Code Nightly, and its `t3` CLI. Install [Superlogical Rex Server](https://www.superlogical.com/rex/docs/installation) separately on hosts that need persistent terminals. On Linux, follow [Superlogical's installer instructions](https://www.superlogical.com/rex/docs/linux/installation#install). Ubuntu's default `rex` package is an unrelated tool, and Loadout cannot set the vendor's APT pin. On macOS, the server ships with the official Rex app. Stapler already runs the signed server as a launchd service and accepts Rex connections over SSH.

Every machine gets Cua Driver and its `cua-driver` MCP server, which lets agents see and operate desktop apps. Loadout installs the Homebrew `cuadriver` cask on macOS and the binary from Cua's GitHub releases on Linux.

On a new Mac, after the first apply, clear the download flag from your own Terminal, then approve Accessibility and Screen Recording:

```sh
xattr -dr com.apple.quarantine /Applications/CuaDriver.app
cua-driver permissions grant
```

Homebrew marks the app as downloaded, and macOS then holds every launch for a first-open approval. Cua Driver always starts in the background, so that dialog never appears, and its processes hang before they run (`cua-driver status` says the daemon isn't running). This Homebrew has no `--no-quarantine`. Agent apps like T3 Code can't clear the flag either, because macOS blocks them from modifying other apps. Run `xattr` from Terminal, and if macOS asks to let Terminal modify apps, allow it. A cask upgrade sets the flag again.

Don't use Cua's install script or `cua-driver connect`: the script installs a second copy outside Homebrew, and `connect` writes MCP entries that Loadout owns.

## Zsh

Loadout manages `~/.zshrc` on macOS and Linux. Put machine-specific aliases, prompts, and plugins in `~/.zshrc.local`. If you already have a `.zshrc`, move those settings into `.zshrc.local` before applying and check `loadout plan` for replacements.

macOS uses its built-in Zsh. On Linux, the first install needs `loadout apply --elevated` if Zsh is missing. Set Zsh as your login shell with `chsh -s "$(command -v zsh)"` if you want it to start by default.

## Apply on a machine

Use Loadout 0.1.6 or later, including the executable background sync uses. Run setup as the normal user, letting individual package steps ask for sudo.

On a new development machine:

```sh
loadout init https://github.com/dan-myles/skills --profile development
```

A noninteractive init without `--profile` selects none and applies only the base and OS layers. `loadout profile set development` saves a choice without applying; `loadout profile set --none` clears it. Review `loadout plan` before applying.

The managed clone tracks `main`. `loadout update` upgrades the CLI; `loadout sync` fetches and applies the loadout. Start a new agent session after applying to pick up changed skills.

## Checks

Before committing skill changes, run `loadout validate .` and the link and header check:

```sh
uv run --with pyyaml python -I docs/check-skills.py
```

It copies every declared skill into a temporary folder, follows every relative link, and checks that each Cooper skill is manual-only with a matching name.
