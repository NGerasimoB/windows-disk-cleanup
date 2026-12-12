# Windows Disk Cleanup

[Русский](README.md) · Codex · 2026.12.13

Inspect Windows disk usage and check selected files before cleanup.

## Examples

> `$windows-disk-cleanup` Find the largest folders in Downloads. Do not delete anything.

Sizes and cleanup candidates with reasons.

## Requirements

Codex · Windows

Windows and PowerShell. Includes `scripts/Inventory.ps1` to check the file list. Start with a read-only review.

## Agent prompt

> Install into Codex from https://github.com/NGerasimoB/windows-disk-cleanup, branch main: . → $CODEX_HOME/skills/windows-disk-cleanup. Copy complete folders with resources, exclude .git and preserve local edits. Check dependencies and skill discovery. Report paths and missing components without running a production task.

## Manual setup

1. Download and extract the [ZIP](https://github.com/NGerasimoB/windows-disk-cleanup/archive/refs/heads/main.zip) or run `git clone --depth 1 https://github.com/NGerasimoB/windows-disk-cleanup.git`.
2. From the checkout copy the root contents (`.`) except `.git` into the folder below. The usual `$CODEX_HOME` is `~/.codex` or `%USERPROFILE%\.codex` on Windows.

| Source | Installed file |
|---|---|
| [.](./SKILL.md) | `$CODEX_HOME/skills/windows-disk-cleanup/SKILL.md` |

## Verify, update and uninstall

- Type `$` in a new Codex chat and select an installed skill such as `$windows-disk-cleanup`. Ask for required inputs without running the task.
- Download the latest version and replace only the chosen folder after saving local edits.
- To uninstall remove only that skill folder from `skills` and start a new chat.

## Version and credits

2026.12.13 · First publication of this Codex package. Prepared by NGerasimoB.

No separate license is specified for this package.
