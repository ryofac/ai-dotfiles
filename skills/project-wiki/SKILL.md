---
name: project-wiki
description: Localiza, consulta e atualiza a wiki do projeto atual no padrão LLM Wiki de Karpathy (raw/ imutável, wiki/ compilada, index.md e log.md). É a segunda etapa da memória, depois da pasta AI central (skill central-memory). Use no início de qualquer tarefa em um projeto, ao registrar conhecimento durável e ao revisar a saúde da wiki. Depois da wiki, siga para a skill project-specs.
---

# Wiki do projeto

Cada projeto mantém o próprio conhecimento numa wiki no padrão LLM Wiki de Karpathy. Ela é a segunda etapa da memória: a pasta AI central guarda o diário das sessões e aponta para cá; o detalhe fica aqui. A wiki pertence ao projeto: conteúdo institucional fica na wiki do projeto institucional e nunca é copiado para bases pessoais ou de outros projetos.

## 1. Localizar

Procure nesta ordem e pare no primeiro resultado:

1. Caminho declarado no `AGENTS.md`, `CLAUDE.md` ou `README.md` do projeto.
2. `wiki/index.md` na raiz do projeto.
3. `docs/wiki/index.md`.
4. Repositório de wiki ao lado do projeto: diretório irmão, ou irmão do diretório pai, chamado `<projeto>-wiki`, `*-wiki` ou `*-docs-wiki` e que contenha `wiki/index.md`.

Se o cartão do projeto na pasta AI central indicar a wiki, use esse caminho. Se houver mais de um candidato, pergunte qual usar. Se não houver wiki, informe e pergunte antes de criar uma. Nunca a inicialize por conta própria.

Antes de ler ou escrever, leia o esquema da wiki: o `AGENTS.md` da raiz da wiki, quando existir. As regras dele prevalecem sobre esta skill.

## 2. Consultar (query)

1. Comece por `wiki/index.md`.
2. Busque em `wiki/` os termos da tarefa e seus sinônimos.
3. Leia só os artigos relevantes. Siga os links `Raw` quando um fato for decisivo.
4. Use a wiki como contexto, não como verdade final: confirme no código, nos dados ou na fonte antes de agir sobre um fato crítico.

Uma consulta comum não escreve arquivos.

## 3. Atualizar (ingest)

Atualize a wiki ao fim de uma tarefa que gerou conhecimento durável: decisão técnica, comportamento confirmado, integração descoberta, causa raiz, contrato entre serviços, restrição operacional ou lacuna relevante. Não registre detalhes efêmeros, segredos, credenciais nem dados pessoais.

Se a skill `karpathy-llm-wiki` estiver instalada, siga os modelos e o fluxo dela. Na ausência, aplique o essencial:

1. **Fonte em `raw/`.** Preserve a evidência em `raw/<tema>/AAAA-MM-DD-slug.md`, com cabeçalho de origem, data de coleta e data de publicação. `raw/` é imutável: nunca edite, reformate ou apague arquivos existentes. Para conhecimento vindo do código, cite repositório, caminho e símbolo em vez de copiar código.
2. **Triagem.** Busque na wiki as entidades da fonte e classifique como `New`, `Update`, `Disputed` ou `No material`.
3. **Compilação.** Crie ou atualize artigos em `wiki/<tema>/<artigo>.md`, com um só nível de tema e nomes em kebab-case, sempre com o bloco:

   ```markdown
   > Sources: Autor ou organização, AAAA-MM-DD
   > Raw: [fonte](../../raw/tema/arquivo.md)
   > Updated: AAAA-MM-DD
   ```

   Todo número, data ou citação que sustenta o texto precisa existir literalmente nas fontes ligadas. Diferencie fato confirmado, inferência e pendência. Quando as fontes divergirem, mantenha os dois lados e marque `Disputed`.
4. **Índice e log.** Mantenha uma linha por artigo em `wiki/index.md`, agrupada por tema, com link, resumo e data. Acrescente ao fim de `wiki/log.md`:

   ```markdown
   ## [AAAA-MM-DD] ingest | Título
   - Disposition: New
   - Raw: raw/tema/arquivo.md
   - Updated: Título de outro artigo afetado
   ```

   O log só recebe acréscimos. Nunca reescreva entradas anteriores.
5. **Relato.** Informe os artigos criados e alterados, as divergências e as lacunas.

## 4. Revisar (lint)

Quando pedido, ou depois de mudanças grandes, procure páginas órfãs, links quebrados, `Raw` ausente ou inválido, fatos sem evidência, conteúdo duplicado e sínteses desatualizadas. Rode o verificador da skill `karpathy-llm-wiki` quando ela existir (`scripts/check_evidence.py <raiz-da-wiki>`). Corrija sozinho só o índice e links inequívocos; relate o resto e registre o resultado no log.

## Regras

- **Um escritor por vez.** Em trabalho com vários agentes, só o agente responsável pela integração edita a wiki. Os demais devolvem sugestões com página, fato e evidência.
- Não renomeie, mova nem apague artigos existentes sem autorização.
- Não registre autoria de IA: nenhuma menção a modelos, agentes ou ferramentas como autores nas páginas, no índice ou no log.
- Não faça commit da wiki sem pedido. Quando pedido, use a skill `personal-commit`.
- Em seguida, verifique as specs do projeto com a skill `project-specs`.
