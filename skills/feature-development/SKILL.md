---
name: feature-development
description: Planeja, implementa e valida funcionalidades de software.
---

# Desenvolvimento de funcionalidades

1. Consulte o `AGENTS.md`, o cartão do projeto na pasta AI central (skill `central-memory`), a wiki do projeto (skill `project-wiki`) e, por fim, as specs (skill `project-specs`).
2. Identifique requisitos e critérios de aceitação a partir das specs.
3. Inspecione a implementação existente e avalie impactos entre serviços.
4. Use o architect quando a complexidade justificar e o designer quando houver interface.
5. Se a funcionalidade muda comportamento especificado, prepare a proposta de mudança e peça aprovação antes de aplicá-la.
6. Implemente somente o escopo solicitado e preserve alterações de outros agentes.
7. Execute os testes aplicáveis e, com interface, verifique no navegador (skill `browser-check`).
8. Solicite revisão especializada quando necessário.
9. Atualize a documentação afetada e feche a sessão com a skill `project-handoff` (wiki, depois pasta central). Não altere specs estabelecidas.

Não use worktrees sem autorização. Não faça push nem merge automaticamente.
Não atribua autoria à IA em código, commits ou documentos.
Informe resultados e limitações.
