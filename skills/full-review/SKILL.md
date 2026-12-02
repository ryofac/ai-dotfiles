---
name: full-review
description: Realiza revisão de código, segurança, regras de negócio, specs, interface e testes.
---

# Revisão completa

Identifique o escopo e as alterações a revisar. Consulte a wiki do projeto e as specs aplicáveis.

Quando apropriado, distribua a análise entre:
- reviewer: bugs, regressões e qualidade.
- security: vulnerabilidades e segurança.
- business: conformidade funcional e com as specs.
- qa: cobertura e critérios de aceitação.
- designer: interface, acessibilidade e responsividade, com verificação no navegador.

Confira também:
- se alguma spec estabelecida foi alterada sem autorização expressa;
- se commits, diffs, PRs ou documentos atribuem autoria à IA (`Co-authored-by`, `Generated with`, assinaturas e similares).

Consolide os resultados, elimine duplicatas e classifique por severidade.
Informe arquivo, linha, evidência e recomendação.
Diferencie problemas confirmados de hipóteses.

Não modifique código. Não invente requisitos.
Não afirme que testes passaram sem executá-los.
