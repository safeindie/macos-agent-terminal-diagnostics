#!/usr/bin/env bash
set -euo pipefail

echo "=== macOS Agent Terminal TCC / uv_cwd Diagnostic ==="
echo "CWD: $(pwd)"

case "$(pwd)" in
  "$HOME/Desktop"*|"$HOME/Documents"*|"$HOME/Downloads"*|"$HOME/Library/Mobile Documents"*)
    echo "[WARN] Current directory is inside a macOS TCC-protected folder."
    echo "       Background terminal daemons (Rex Server / Herdr / launchd) need explicit TCC permission or a workspace outside TCC (e.g. ~/dev)."
    ;;
  *)
    echo "[OK] Current directory is outside standard macOS TCC user folders."
    ;;
esac

echo ""
echo "=== Parent Process Chain ==="
pid=$$
for _ in 1 2 3 4 5 6; do
  line=$(ps -o pid=,ppid=,comm= -p "$pid" 2>/dev/null || true)
  [ -z "$line" ] && break
  echo "  $line"
  ppid=$(echo "$line" | awk '{print $2}')
  [ -z "$ppid" ] || [ "$ppid" = "0" ] || [ "$ppid" = "$pid" ] && break
  pid="$ppid"
done

echo ""
echo "Full fix guide: https://vibecompare.io/guides/herdr-rex-macos-tcc-eperm-uv-cwd"
