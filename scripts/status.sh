#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
SCRIPT_REPO="$(dirname -- "$SCRIPT_DIR")"
REPO="${AI_DOTFILES_DIR:-$SCRIPT_REPO}"; KNOWLEDGE="${KNOWLEDGE_DIR:-$HOME/Works/llm-knowledge}"
[[ -d "$REPO/.git" ]] || { echo "ai-dotfiles não encontrado: $REPO" >&2; exit 1; }
show_repo() {
  local label="$1" dir="$2"; echo "=== $label ($dir) ==="
  if [[ -d "$dir/.git" ]]; then
    git -C "$dir" status -sb
    if [[ "$label" == ai-dotfiles ]]; then git -C "$dir" diff -- codex/AGENTS.md codex/RTK.md codex/agents antigravity/agents hermes skills scripts shell/codex-herdr.sh; else git -C "$dir" status --short -- AI/; fi
  else echo "Repositório ausente."; fi; echo
}
show_repo ai-dotfiles "$REPO"; show_repo knowledge "$KNOWLEDGE"
compare() { local a="$1" b="$2"; if [[ -f "$a" && -f "$b" ]]; then cmp -s "$a" "$b" && echo "IGUAL $a" || echo "DIFERENTE $a <-> $b"; elif [[ -e "$a" || -e "$b" ]]; then echo "AUSENTE em um lado: $a <-> $b"; fi; }
source "$SCRIPT_DIR/lists.sh"
for s in "${SKILLS[@]}"; do compare "$HOME/.hermes/skills/$HERMES_SKILL_CATEGORY/$s/SKILL.md" "$REPO/skills/$s/SKILL.md"; done
for p in "${PROFILES[@]}"; do
  profile_dir="$HOME/.hermes/profiles/$p"
  [[ -d "$profile_dir" ]] || { echo "AUSENTE perfil Hermes: $p"; continue; }
  compare "$profile_dir/SOUL.md" "$REPO/hermes/$p/SOUL.md"
  for s in "${SKILLS[@]}"; do compare "$profile_dir/skills/$HERMES_SKILL_CATEGORY/$s/SKILL.md" "$REPO/skills/$s/SKILL.md"; done
done
for s in "${SKILLS[@]}"; do
  compare "$HOME/.agents/skills/$s/SKILL.md" "$REPO/skills/$s/SKILL.md"
  compare "$HOME/.gemini/config/skills/$s/SKILL.md" "$REPO/skills/$s/SKILL.md"
done
compare "$HOME/.codex/AGENTS.md" "$REPO/codex/AGENTS.md"
compare "$HOME/.codex/RTK.md" "$REPO/codex/RTK.md"
shopt -s nullglob
for f in "$HOME"/.codex/agents/*.toml; do compare "$f" "$REPO/codex/agents/$(basename "$f")"; done
for f in "$REPO"/codex/agents/*.toml; do compare "$HOME/.codex/agents/$(basename "$f")" "$f"; done
for f in "$HOME"/.gemini/config/agents/*.md; do compare "$f" "$REPO/antigravity/agents/$(basename "$f")"; done
for f in "$REPO"/antigravity/agents/*.md; do compare "$HOME/.gemini/config/agents/$(basename "$f")" "$f"; done
for s in "${SKILLS[@]}"; do
  a="$HOME/.agents/skills/$s"; b="$REPO/skills/$s"
  if [[ -d "$a" && -d "$b" ]]; then diff -qr --exclude='.git' --exclude='.cache' --exclude='__pycache__' "$a" "$b" || true; elif [[ -e "$a" || -e "$b" ]]; then echo "Skill ausente em um lado: $s"; fi
done
for s in "${EXTERNAL_SKILLS[@]}"; do
  [[ -d "$HOME/.agents/skills/$s" ]] && echo "OK skill externa: $s" || echo "AUSENTE skill externa: $s"
done
CENTRAL="${AI_CENTRAL_DIR:-$KNOWLEDGE/AI}"
for f in AGENTS.md INDEX.md Projects Sessions; do [[ -e "$CENTRAL/$f" ]] && echo "OK pasta central: $f" || echo "AUSENTE pasta central: $CENTRAL/$f (rode scripts/init-central.sh)"; done
command -v rtk >/dev/null && echo "OK rtk" || echo "AUSENTE rtk (opcional)"
command -v openspec >/dev/null && echo "OK openspec" || echo "AUSENTE openspec (opcional)"
echo "Somente leitura; nenhuma operação Git remota foi executada."
