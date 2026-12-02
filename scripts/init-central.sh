#!/usr/bin/env bash
# Cria a estrutura da pasta AI central sem sobrescrever nada que já exista.
set -euo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
REPO="${AI_DOTFILES_DIR:-$(dirname -- "$SCRIPT_DIR")}"
CENTRAL="${AI_CENTRAL_DIR:-${KNOWLEDGE_DIR:-$HOME/Works/llm-knowledge}/AI}"
AUTO_YES=0; [[ ${1:-} == --yes ]] && AUTO_YES=1
[[ $# -le 1 ]] || { echo "Uso: $0 [--yes]" >&2; exit 2; }
confirm() { (( AUTO_YES )) && return 0; local a; read -r -p "$1 [s/N] " a; [[ "$a" == s || "$a" == S || "$a" == sim || "$a" == SIM ]]; }
echo "Pasta AI central: $CENTRAL"
if [[ ! -d "$(dirname "$CENTRAL")" ]]; then
  echo "Aviso: $(dirname "$CENTRAL") não existe. Se a base é sincronizada por Git, clone-a antes; um diretório não vazio impede o clone."
fi
confirm "Criar o que faltar em $CENTRAL?" || { echo "Nada foi criado."; exit 0; }
for d in Projects Sessions Inbox; do
  if [[ -d "$CENTRAL/$d" ]]; then echo "Existe: $CENTRAL/$d"; else mkdir -p "$CENTRAL/$d"; echo "Criado: $CENTRAL/$d/"; fi
done
for f in AGENTS.md INDEX.md; do
  if [[ -e "$CENTRAL/$f" ]]; then echo "Existe, mantido: $CENTRAL/$f"; else install -m 0644 "$REPO/central/$f" "$CENTRAL/$f"; echo "Criado: $CENTRAL/$f"; fi
done
echo "Pronto. Nenhum arquivo existente foi alterado."
