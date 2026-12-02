# Listas compartilhadas por export.sh, restore.sh e status.sh. Mantenha-as somente aqui.
# shellcheck disable=SC2034
PROFILES=(assistant designer learning-mentor project-manager researcher reviewer tech-lead)
# Grupos por função. No Hermes, todas as skills vão para o perfil padrão e para todos os perfis.
COMMON_SKILLS=(personal-commit central-memory project-wiki project-specs project-handoff)
# Extras por perfil do Hermes.
TECH_LEAD_SKILLS=(project-onboarding feature-development full-review bug-investigation multi-agent-team tech-lead-orchestration)
DESIGNER_SKILLS=(ui-design browser-check)
# Todas as skills versionadas, instaladas em ~/.agents/skills e ~/.gemini/config/skills.
SKILLS=("${COMMON_SKILLS[@]}" "${TECH_LEAD_SKILLS[@]}" "${DESIGNER_SKILLS[@]}")
# Skills de terceiros usadas pelos agentes e não versionadas aqui.
EXTERNAL_SKILLS=(karpathy-llm-wiki)
# Categoria das skills no Hermes (~/.hermes/skills/<categoria>/<skill>).
HERMES_SKILL_CATEGORY=ai-dotfiles
