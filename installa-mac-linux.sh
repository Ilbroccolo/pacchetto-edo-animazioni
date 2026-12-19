#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_SKILLS="$SCRIPT_DIR/.claude/skills"
DEST_SKILLS="$HOME/.claude/skills"
MCP_DIR="$SCRIPT_DIR/premiere-pro-mcp"

echo "================================================================"
echo "  Installazione Pacchetto Edo: ArtCraft + Premiere + Apple Kit  "
echo "================================================================"
echo ""

# 1. Copia tutte le 34 skill in ~/.claude/skills
mkdir -p "$DEST_SKILLS"
count=0
for skill_dir in "$SRC_SKILLS"/*; do
  if [ -d "$skill_dir" ]; then
    name="$(basename "$skill_dir")"
    rm -rf "$DEST_SKILLS/$name"
    cp -R "$skill_dir" "$DEST_SKILLS/$name"
    echo "  [OK] skill: $name"
    count=$((count + 1))
  fi
done
echo ""
echo "Installate $count skill in: $DEST_SKILLS"
echo ""

# 2. Controllo Node.js
if ! command -v node >/dev/null 2>&1; then
  echo "  [!] Node.js NON trovato. Scaricalo da https://nodejs.org e poi rilancia questo script."
  exit 1
fi
echo "  [OK] Node.js trovato: $(node -v)"

# 3. Setup Premiere Pro MCP
echo ""
echo "--- Configurazione Premiere Pro MCP ---"
cd "$MCP_DIR"
if [ "$(uname -s)" = "Darwin" ]; then
  npm run setup:mac || {
    echo "  [!] setup:mac ha restituito un avviso, provo build manuale..."
    npm install && npm run build
  }
else
  npm install && npm run build
fi

# 4. Registrazione MCP in Claude Code (Premiere Pro + ArtCraft)
if command -v claude >/dev/null 2>&1; then
  echo ""
  echo "--- Registrazione MCP in Claude Code ---"
  claude mcp remove premiere_pro >/dev/null 2>&1 || true
  claude mcp add premiere_pro \
    -e PREMIERE_TEMP_DIR=/tmp/premiere-mcp-bridge \
    -- node "$MCP_DIR/dist/index.js" && \
    echo "  [OK] MCP 'premiere_pro' registrato in Claude Code!"

  # Registra automaticamente i server MCP di ArtCraft se le CLI sono installate
  artcraft_found=0
  for app in effectcraft filmcraft anicraft vectorcraft photocraft; do
    cli="${app}-cli"
    if command -v "$cli" >/dev/null 2>&1; then
      claude mcp remove "$app" >/dev/null 2>&1 || true
      claude mcp add "$app" -- "$cli" mcp && \
        echo "  [OK] MCP ArtCraft '$app' ($cli) registrato in Claude Code!"
      artcraft_found=$((artcraft_found + 1))
    fi
  done

  if [ "$artcraft_found" -eq 0 ]; then
    echo "  [i] CLI di ArtCraft non ancora sul PATH (effectcraft-cli, filmcraft-cli, anicraft-cli)."
    echo "      Scarica ArtCraft Launcher + CLI da: https://getartcraft.com"
    echo "      Poi rilancia questo script (oppure usa Claude: le skill ArtCraft sono gia pronte!)."
  fi
else
  echo ""
  echo "  [!] Claude Code NON trovato. Installalo con:"
  echo "      npm install -g @anthropic-ai/claude-code"
  echo "      e poi rilancia questo script per collegare i server MCP."
fi

echo ""
echo "================================================================"
echo "  FATTO! Tutte le $count skill sono installate.                 "
echo "  - Per ArtCraft (EffectCraft / FilmCraft / AniCraft):          "
echo "    scarica gratis da https://getartcraft.com                   "
echo "  - Per Premiere Pro: Finestra > Estensioni > MCP Bridge (CEP)  "
echo "    Temp Directory: /tmp/premiere-mcp-bridge -> Start Bridge    "
echo "================================================================"
echo "Leggi LEGGIMI-EDO.md per tutti i prompt pronti!"
