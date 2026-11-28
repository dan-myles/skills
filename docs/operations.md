# Operating the loadout

How machines apply this loadout and where each agent gets its skills.

This repository is Dan's [loadout](https://github.com/dan-myles/loadout), the source his machines apply with the loadout CLI. The manifests declare skills, enabled agents, programs, and MCP servers. The deployment source is `main`; editing this checkout does not apply a machine.

## Profiles and layout

Skill sources live in `skills/<name>`, following [the starter loadout](https://github.com/dan-myles/loadout/tree/main/examples/starter).

- `loadout.toml` shares four skills and the `executor` MCP with Claude and Codex on every machine.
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

Capy has no documented user-level skills folder, so it isn't declared. Its docs only cover repository `.agents/skills` and `.claude/skills`, Drive, and plugins.

## Personal skills and services

The `executor` MCP uses <https://mcp.executor.sh/mcp> for all enabled agents. Sign in to Executor separately in each client.

The automatic [personal-messaging skill](../skills/personal-messaging/SKILL.md) keeps messages to other people concise and needs Dan's instruction before sending.

## Agent tools

The development profile declares Claude Code, Codex, T3 Code Nightly, and its `t3` CLI. Install [Superlogical Rex Server](https://www.superlogical.com/rex/docs/installation) separately on hosts that need persistent terminals. On Linux, follow [Superlogical's installer instructions](https://www.superlogical.com/rex/docs/linux/installation#install). Ubuntu's default `rex` package is an unrelated tool, and Loadout cannot set the vendor's APT pin. On macOS, the server ships with the official Rex app. Stapler already runs the signed server as a launchd service and accepts Rex connections over SSH.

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
