# Regras globais

## Contexto do projeto

A memória tem duas etapas: a pasta AI central do computador (`$AI_CENTRAL_DIR`, padrão `~/Works/llm-knowledge/AI`) e a wiki de cada projeto, no padrão LLM Wiki de Karpathy.

- Antes de qualquer tarefa num projeto, leia a memória central (skill `central-memory`), depois a wiki do projeto (skill `project-wiki`) e, por fim, as specs (skill `project-specs`).
- Ao fim de cada sessão de projeto, feche a sessão com a skill `project-handoff`: primeiro a wiki, se houve conhecimento durável, depois o diário, o cartão e o índice da pasta central.
- Com subagentes, só a sessão principal escreve na wiki e na central; os subagentes devolvem sugestões.
- A central recebe só resumos e ponteiros: sem código, credenciais, dados pessoais ou conteúdo institucional restrito.

## Specs

- Specs estabelecidas, como `openspec/specs/` e as mudanças arquivadas, são somente leitura. Não as edite, não aplique deltas e não arquive mudanças sem autorização expressa do usuário, dada na conversa atual e nomeando a spec ou a mudança.
- Mudança de comportamento especificado entra como proposta em `openspec/changes/<id>/` ou é relatada para aprovação.

## Autoria

- Não atribua autoria à IA. Não adicione `Co-authored-by`, `Generated with`, `Assisted-by`, assinaturas ou menções a modelos, agentes e ferramentas como autores em commits, PRs/MRs, issues, comentários de código, documentação, changelog ou wiki.
- Não altere `user.name`, `user.email`, autor nem committer do Git.

## Commits

- Ao preparar uma mensagem de commit ou criar um commit solicitado, use a skill `personal-commit` e as regras do repositório. Commit, push e merge só quando pedidos.

## Terminal

- Se o `rtk` estiver instalado, siga `~/.codex/RTK.md` para reduzir a saída dos comandos. Caso contrário, use os comandos normais.
