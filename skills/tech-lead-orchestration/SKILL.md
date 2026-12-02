---
name: tech-lead-orchestration
description: Orquestra a criação de features de ponta a ponta, descobrindo os agentes disponíveis (Herdr, Codex, Hermes, Antigravity), consultando a wiki e as specs do projeto e aplicando personal-commit e RTK quando instalado.
---

# Orquestração de features pelo Tech Lead

Use este procedimento ao liderar uma feature com vários agentes.

## 1. Contexto e capacidades

1. Confirme a raiz do projeto, o estado do Git e o `AGENTS.md`.
2. Leia o cartão do projeto na pasta AI central (skill `central-memory`), depois a wiki do projeto (skill `project-wiki`) e, por fim, as specs (skill `project-specs`).
3. Descubra os agentes disponíveis:
   - `~/.codex/agents/*.toml` e `.codex/agents/*.toml` do projeto, lendo nome e descrição de cada um;
   - com `HERDR_ENV=1`, `herdr agent list` e `herdr agent start --help`;
   - skills em `~/.agents/skills/` e no perfil atual.

## 2. Planejamento

1. Defina objetivo, escopo, componentes afetados, dependências, critérios de aceitação derivados das specs e testes necessários.
2. Se a feature muda comportamento especificado, prepare a proposta de mudança (skill `project-specs`) e peça aprovação antes de aplicá-la.
3. Separe tarefas **paralelas** (arquivos independentes, sem sobreposição de escrita) e **sequenciais** (dependem de contratos ou saídas anteriores).
4. Escolha para cada etapa o agente mais adequado, incluindo o designer quando houver interface. Não suba agentes extras sem necessidade.
5. Defina quem escreve na wiki e na pasta central: por padrão, só você.

## 3. Execução

Toda delegação leva objetivo, arquivos permitidos, critérios de aceitação e as regras comuns: consultar memória central, wiki e specs, não editar a central nem a wiki (devolver sugestões), não alterar specs estabelecidas sem autorização expressa, não atribuir autoria à IA, sem push, merge ou worktrees, e usar `personal-commit` se houver commit.

- **Herdr (`HERDR_ENV=1`):**
  1. `herdr pane split --current --direction <right|down> --cwd "$PWD" --no-focus`
  2. `herdr agent start <nome> --kind <kind> --pane <pane_id>`
  3. `herdr agent prompt <nome> "<prompt>" --wait --timeout 120000`
  4. Acompanhe com `herdr agent list`, `herdr agent read <nome> --source recent-unwrapped --lines 120` e `herdr agent wait`.
- **Codex ou delegação nativa:** passe contexto objetivo e limites de arquivos.

## 4. Validação e entrega

1. Rode testes, lint e build aplicáveis. Se o `rtk` estiver instalado, use-o (`rtk pytest -q`, `rtk npm run build`); senão, os comandos normais.
2. Acione revisão especializada quando a mudança justificar, e o designer com a skill `browser-check` quando houver interface.
3. Confira a conformidade com as specs e que nenhuma spec estabelecida foi alterada sem autorização.
4. Confira `git status` e `git diff`: nada fora do escopo, nenhum conflito entre agentes e nenhuma atribuição de autoria à IA.
5. Consolide as sugestões dos agentes e feche a sessão com a skill `project-handoff`: primeiro a wiki, depois a pasta AI central.
6. Não execute `git push` nem `git merge` automaticamente. Se pedirem commit, use `personal-commit`.
7. Relate o que foi implementado, os testes com os resultados reais, o que foi registrado na wiki e na central e as pendências.
