---
name: project-onboarding
description: Prepara projetos novos ou existentes para desenvolvimento multiagente, ligando o projeto à sua wiki (padrão LLM Wiki de Karpathy) e às suas specs. Use quando pedirem para preparar, inicializar, documentar ou atualizar o contexto de um projeto.
---

# Objetivo

Preparar o projeto atual para desenvolvimento assistido por vários agentes, preservando sua arquitetura, documentação e convenções.

# Procedimento

## 1. Diagnóstico

- Identifique a raiz do projeto e o estado do Git.
- Consulte a documentação existente.
- Identifique tecnologias, frameworks, dependências, frontend, backend, serviços e banco de dados.
- Identifique comandos de execução, build e testes.

## 2. Wiki

- Localize a wiki do projeto com a skill `project-wiki`.
- Se não houver, proponha onde criá-la (`wiki/` e `raw/` no próprio repositório, ou um repositório `<projeto>-wiki` ao lado) e só a crie com autorização. Na criação, inclua `wiki/index.md`, `wiki/log.md` e, se útil, um `AGENTS.md` de esquema para a wiki.
- Com autorização, faça o ingest dos documentos existentes, como arquitetura, regras de negócio, decisões e testes. Os originais ficam onde estão ou são copiados para `raw/` sem alteração.

## 3. Memória central

- Registre o projeto na pasta AI central (skill `central-memory`): crie o cartão em `Projects/<projeto>.md`, com repositório, wiki e specs, e a linha no `INDEX.md`.

## 4. Specs

- Localize as specs com a skill `project-specs` e registre na wiki onde elas estão e como são mantidas.
- Não crie nem altere specs estabelecidas nesta etapa.

## 5. Análise especializada

Quando a complexidade justificar, use architect, business, qa, security e designer. Evite delegações desnecessárias em projetos pequenos.

## 6. AGENTS.md do projeto

Crie ou atualize o `AGENTS.md` para orientar sessões futuras:

- onde estão a wiki e as specs, e a ordem de leitura antes de agir: pasta AI central, wiki e specs;
- que cada sessão termina com a skill `project-handoff`;
- comandos de execução, build e testes;
- limites entre componentes e regras para trabalho paralelo, sem Git Worktrees como padrão;
- regras do projeto: specs estabelecidas só mudam com autorização expressa e nada atribui autoria à IA.

Reutilize documentos que já cumprem essas funções. Não duplique informações.

## Restrições

- Não modifique código-fonte.
- Não invente regras de negócio.
- Não sobrescreva documentação válida.
- Não exponha informações sensíveis.
- Não execute commits ou pushes automaticamente.

## Resultado

Apresente os arquivos criados ou atualizados, onde ficaram a wiki, as specs e o cartão na central, as pendências e as recomendações.
