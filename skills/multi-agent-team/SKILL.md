---
name: multi-agent-team
description: Coordena agentes independentes utilizando o Herdr.
---

# Coordenação de equipe

Confirme que a sessão está dentro do Herdr. Consulte a skill oficial do Herdr.

1. Identifique o workspace atual.
2. Analise as tarefas e suas dependências.
3. Identifique atividades que podem ocorrer em paralelo.
4. Defina responsabilidades e arquivos de cada agente, e quem será o único a escrever na wiki do projeto e na pasta AI central.
5. Inicie somente os agentes necessários.
6. Distribua tarefas com critérios de aceitação e as regras comuns: consultar wiki e specs, não alterar specs estabelecidas sem autorização expressa e não atribuir autoria à IA.
7. Acompanhe os estados dos agentes.
8. Consolide os resultados e as sugestões e feche a sessão com a skill `project-handoff`.

Não utilize Git Worktrees.
Não permita alterações concorrentes no mesmo arquivo.
Não interfira em outros workspaces.
Não inicie novos agentes sem necessidade.
Não realize push ou merge automaticamente.
