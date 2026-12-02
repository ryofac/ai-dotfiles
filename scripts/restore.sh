#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
SCRIPT_REPO="$(dirname -- "$SCRIPT_DIR")"
REPO="${AI_DOTFILES_DIR:-$SCRIPT_REPO}"
AUTO_YES=0; [[ ${1:-} == --yes ]] && AUTO_YES=1
[[ $# -le 1 ]] || { echo "Uso: $0 [--yes]" >&2; exit 2; }
[[ -d "$REPO/.git" ]] || { echo "Repositório não encontrado: $REPO" >&2; exit 1; }
confirm() { (( AUTO_YES )) && return 0; local a; read -r -p "$1 [s/N] " a; [[ "$a" == s || "$a" == S || "$a" == sim || "$a" == SIM ]]; }
restore_file() {
  local src="$1" dst="$2"; [[ -f "$src" ]] || return 0
  [[ -e "$dst" ]] && cmp -s "$src" "$dst" && { echo "Igual: $dst"; return 0; }
  if [[ -e "$dst" ]]; then confirm "Substituir $dst (backup será criado)?" || return 0; cp -p "$dst" "$dst.backup-$(date +%Y%m%d-%H%M%S)"; else confirm "Instalar $dst?" || return 0; fi
  mkdir -p "$(dirname "$dst")"; install -m 0644 "$src" "$dst"; echo "Restaurado: $dst"
}
restore_tree() {
  local src="$1" dst="$2" f rel target mode; [[ -d "$src" ]] || return 0
  while IFS= read -r -d '' f; do
    rel="${f#"$src"/}"; target="$dst/$rel"; mode=0644; [[ "$rel" == *.sh || "$rel" == *.py || "$rel" == *.pl ]] && mode=0755
    if [[ -e "$target" ]] && cmp -s "$f" "$target"; then continue; fi
    if [[ -e "$target" ]]; then confirm "Substituir $target (backup será criado)?" || continue; cp -p "$target" "$target.backup-$(date +%Y%m%d-%H%M%S)"; else confirm "Instalar $target?" || continue; fi
    mkdir -p "$(dirname "$target")"; install -m "$mode" "$f" "$target"
  done < <(find "$src" -type f -not -path '*/.git/*' -print0)
}
source "$SCRIPT_DIR/lists.sh"
# Hermes: skills na categoria ai-dotfiles; perfis criados pelo próprio Hermes quando faltarem.
hermes_skills() { local s; for s in "${SKILLS[@]}"; do restore_tree "$REPO/skills/$s" "$1/$HERMES_SKILL_CATEGORY/$s"; done
  restore_file "$REPO/hermes/skills-category.md" "$1/$HERMES_SKILL_CATEGORY/DESCRIPTION.md"; }
if [[ -d "$HOME/.hermes" ]]; then
  hermes_skills "$HOME/.hermes/skills"
  for p in "${PROFILES[@]}"; do
    profile_dir="$HOME/.hermes/profiles/$p"
    if [[ ! -d "$profile_dir" ]]; then
      if command -v hermes >/dev/null && confirm "Criar o perfil Hermes $p, clonado do perfil ativo?"; then hermes profile create "$p" --clone >/dev/null
      else echo "Perfil Hermes ausente, ignorado: $p"; continue; fi
    fi
    restore_file "$REPO/hermes/$p/SOUL.md" "$profile_dir/SOUL.md"
    hermes_skills "$profile_dir/skills"
  done
else echo "Hermes não encontrado em ~/.hermes; perfis e skills do Hermes ignorados."; fi
restore_file "$REPO/codex/AGENTS.md" "$HOME/.codex/AGENTS.md"
restore_file "$REPO/codex/RTK.md" "$HOME/.codex/RTK.md"
shopt -s nullglob
for f in "$REPO"/codex/agents/*.toml; do restore_file "$f" "$HOME/.codex/agents/$(basename "$f")"; done
for f in "$REPO"/antigravity/agents/*.md; do restore_file "$f" "$HOME/.gemini/config/agents/$(basename "$f")"; done
for s in "${SKILLS[@]}"; do
  restore_tree "$REPO/skills/$s" "$HOME/.agents/skills/$s"
  restore_tree "$REPO/skills/$s" "$HOME/.gemini/config/skills/$s"
done
for s in "${EXTERNAL_SKILLS[@]}"; do
  [[ -d "$HOME/.agents/skills/$s" ]] || echo "Aviso: skill externa ausente em ~/.agents/skills: $s (veja o README)."
done
echo "Restauração concluída; config.toml, credenciais e históricos não são aplicados."
