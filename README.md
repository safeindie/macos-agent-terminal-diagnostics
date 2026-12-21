# macOS Agent Terminal Diagnostics (TCC / `EPERM` / `uv_cwd`)

A lightweight, read-only diagnostic script for macOS developers hitting `EPERM: operation not permitted, uv_cwd` when running AI coding agents (Claude Code, Codex CLI, OpenCode) inside persistent background terminal servers such as **Rex** or **Herdr**.

## Why `EPERM` / `uv_cwd` Happens on macOS

On macOS, TCC (Transparency, Consent, and Control) grants folder access (`~/Desktop`, `~/Documents`, `~/Downloads`, iCloud Drive) to the **responsible process**—not necessarily the child shell running your coding agent. When a terminal server is launched by `launchd` or a background daemon instead of a GUI terminal app, Node.js / libuv calls to `uv_cwd` inside protected folders fail with `EPERM`.

## Quick Diagnostic

```bash
chmod +x check-tcc.sh
./check-tcc.sh
```

The script checks:
1. Whether your current working directory is inside a macOS TCC-protected path (`Desktop`, `Documents`, `Downloads`, `Mobile Documents`).
2. Parent process chain (`ps -o pid,ppid,comm`) to identify the TCC responsible process.
3. Whether `Full Disk Access` or a non-TCC workspace path (e.g., `~/dev` or `~/src`) is recommended.

## Full Fix Guide & Terminal Comparisons

- Step-by-step macOS TCC responsible-process fix for Herdr & Rex: https://vibecompare.io/guides/herdr-rex-macos-tcc-eperm-uv-cwd
- Rex Terminal field guide (`libghostty` + `OSC 7501` + persistent server): https://vibecompare.io/tools/rex
- Multi-agent terminal comparison (Rex vs T3 Code vs Herdr): https://vibecompare.io/compare/rex-vs-t3-code-vs-herdr
