# Windows Disk Cleanup

**Inspect Windows disk usage and check selected files before cleanup.**

Codex · Windows · PowerShell · 2026.12.13 · [Русский](README.md)

[Features](#features) · [Install](#install) · [Commands](#commands) · [FAQ](#faq)

<a name="features"></a>

## What Windows Disk Cleanup does

```text
$windows-disk-cleanup Find the largest folders in Downloads. Do not delete anything.
```

Sizes and cleanup candidates with reasons.

## Why use it

A 10 GB folder might be an active project. See what uses space first, choose specific files and check whether they changed since the scan before removing anything.

## How it works

1. Measure the chosen drive or folder.
2. Group candidates by cleanup conditions.
3. After separate approval verify the list and measure again.

<a name="install"></a>

## Installation

Paste into Codex:

```text
Install from https://github.com/NGerasimoB/windows-disk-cleanup, branch main:
. → $CODEX_HOME/skills/windows-disk-cleanup
Copy the folders with resources, excluding .git. A dot means the repository root.
CODEX_HOME defaults to ~/.codex. Preserve local edits.
Check dependencies and skill discovery. Report missing components.
Do not run production tasks during setup.
```

<details>
<summary><strong>Requirements and dependencies</strong></summary>

Codex · Windows

Windows and PowerShell. Includes `scripts/Inventory.ps1` to check the file list. Start with a read-only review.

</details>

<details>
<summary><strong>Manual installation and setup</strong></summary>

1. Download and extract the [ZIP](https://github.com/NGerasimoB/windows-disk-cleanup/archive/refs/heads/main.zip) or run `git clone --depth 1 https://github.com/NGerasimoB/windows-disk-cleanup.git`.
2. From the checkout copy the root contents (`.`) except `.git` into the folder below. The usual `$CODEX_HOME` is `~/.codex` or `%USERPROFILE%\.codex` on Windows.

| Source | Installed file |
|---|---|
| [.](./SKILL.md) | `$CODEX_HOME/skills/windows-disk-cleanup/SKILL.md` |

</details>

<details>
<summary><strong>Verification, updates and removal</strong></summary>

- Type `$` in a new Codex chat and select an installed skill such as `$windows-disk-cleanup`. Ask for required inputs without running the task.
- Download the latest version and replace only the chosen folder after saving local edits.
- To uninstall remove only that skill folder from `skills` and start a new chat.

</details>

<a name="commands"></a>

## Commands

| Request | Result |
| :--- | :--- |
| `$windows-disk-cleanup List caches belonging to open applications separately` | Items to reconsider after closing apps |
| `$windows-disk-cleanup Compare the saved list with current files without deleting` | Changed and missing entries |

<a name="faq"></a>

## FAQ

<details>
<summary><strong>Does scanning delete files?</strong></summary>

No. Measurement and deletion require separate requests.

</details>

<details>
<summary><strong>Why might reclaimed space differ from the estimate?</strong></summary>

Files may change or be locked. A fresh measurement establishes the result.

</details>

<details>
<summary><strong>Change history</strong></summary>

2026.12.13 · First publication of this Codex package. Prepared by NGerasimoB.

</details>

<details>
<summary><strong>Technical documentation</strong></summary>

- [windows-disk-cleanup](./SKILL.md)
- [Inventory.ps1](scripts/Inventory.ps1)

</details>

<details>
<summary><strong>License and sources</strong></summary>

No separate license is specified for this package.

</details>

---

Package by [NGerasimoB](https://github.com/NGerasimoB) · [More skills](https://github.com/NGerasimoB?tab=repositories)
