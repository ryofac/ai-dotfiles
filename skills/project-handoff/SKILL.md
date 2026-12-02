---
name: project-handoff
description: Fecha uma sessão de projeto atualizando as duas etapas de memória, primeiro a wiki do projeto e depois a pasta AI central. Use ao fim de cada sessão de projeto, quando o usuário encerrar o trabalho ou pedir um handoff, e antes da resposta final de uma tarefa concluída.
---

# Fechamento de sessão

## Quando

- O usuário encerra o trabalho, pede handoff ou troca de projeto.
- Uma tarefa num projeto termina e você vai dar a resposta final.

Com vários agentes, só o responsável pela integração fecha a sessão; os demais entregam suas sugestões a ele.

## 1. Levantar

Confira o estado do Git (branch, arquivos alterados e commits da sessão), os testes executados com os resultados reais e as decisões tomadas.

## 2. Wiki do projeto (skill `project-wiki`)

- Se a sessão gerou conhecimento durável, como decisão, comportamento confirmado, causa raiz, contrato ou lacuna, faça o ingest na wiki: fonte em `raw/`, artigo, índice e log.
- Se não gerou nada durável, não force um artigo. Registre só no diário da central.
- Divergências com as specs entram como `Disputed` ou pendência; as specs não mudam (skill `project-specs`).
- Se o projeto não tiver wiki, pergunte antes de criar. Até lá, o registro fica só na central.

## 3. Pasta AI central (skill `central-memory`)

Registre a sessão no diário, atualize o cartão do projeto e a linha do índice, com links para as páginas da wiki atualizadas.

## 4. Relatar

Informe, em poucas linhas, o que foi registrado na wiki e na central e o que ficou pendente.

## Regras

- Não registre credenciais, segredos nem dados pessoais. Na central, só resumo e ponteiros.
- Não atribua autoria à IA nos registros.
- Não faça commits, pulls ou pushes sem pedido.
