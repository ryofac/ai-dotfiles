---
name: bug-investigation
description: Investiga bugs e identifica causas raiz com evidências.
---

# Investigação de problemas

1. Identifique sintomas e contexto.
2. Consulte a wiki do projeto (skill `project-wiki`) e as specs (skill `project-specs`): o comportamento esperado vem delas.
3. Consulte logs e documentação.
4. Reproduza o problema quando possível.
5. Formule hipóteses verificáveis.
6. Use o debugger ou outros especialistas se necessário.
7. Identifique a causa raiz.
8. Proponha uma correção direcionada.
9. Defina testes de regressão.
10. Se a tarefa permitir escrita, registre a causa raiz confirmada ao fechar a sessão (skill `project-handoff`); caso contrário, devolva a sugestão de registro.

Evite correções especulativas. Diferencie sintomas e causas.
Não implemente a correção sem autorização.
Se o bug estiver na própria spec, relate e proponha a mudança; não a edite.
