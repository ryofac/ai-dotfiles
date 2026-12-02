---
name: central-memory
description: Lê e atualiza a memória central de IA do computador (pasta AI, padrão ~/Works/llm-knowledge/AI), primeira das duas etapas de memória. Use no início de uma sessão para retomar o estado de um projeto e no fechamento de cada sessão de projeto para registrar o que foi feito. O conhecimento detalhado de cada projeto fica na wiki dele (skill project-wiki).
---

# Memória central

## Duas etapas

| Etapa | Onde | O que guarda |
|---|---|---|
| 1. Central | Pasta `AI` do computador: `$AI_CENTRAL_DIR`, padrão `~/Works/llm-knowledge/AI` | Visão entre projetos: o que cada sessão fez, estado, pendências, próxima ação e onde está o detalhe |
| 2. Projeto | Wiki do projeto, no padrão LLM Wiki de Karpathy | Conhecimento durável do projeto, com evidências |

A central aponta para a wiki; não copia o conteúdo dela.

## Estrutura

```text
AI/
├── AGENTS.md                                   # protocolo; prevalece sobre esta skill
├── INDEX.md                                    # uma linha por projeto
├── Projects/<projeto>.md                       # cartão do projeto
├── Sessions/AAAA-MM/AAAA-MM-DD-<projeto>.md    # diário de sessões
└── Inbox/                                      # entradas ainda sem destino
```

Outras pastas pessoais, como `Research/`, `Reviews/`, `Learning/` e `Templates/`, seguem os próprios protocolos.

`<projeto>` é o nome da pasta raiz do projeto em kebab-case, ou o nome declarado no `AGENTS.md` dele. Use o mesmo identificador no índice, no cartão e no diário.

Se a pasta `AI` ou a estrutura não existirem, avise e indique o `scripts/init-central.sh` do ai-dotfiles. Não crie a estrutura sem autorização.

## Início da sessão

1. Leia `AI/AGENTS.md`, se existir, e `AI/INDEX.md`.
2. Leia `AI/Projects/<projeto>.md`: estado, pendências, próxima ação e onde estão a wiki e as specs.
3. Se precisar de mais contexto, leia as entradas recentes do projeto em `Sessions/`.
4. Siga para a wiki (skill `project-wiki`) e as specs (skill `project-specs`).

Trate a central como ponto de partida e confirme no repositório o que for decisivo.

## Fechamento da sessão

Faça depois de atualizar a wiki (skill `project-handoff`).

1. **Diário.** Crie ou complete `Sessions/AAAA-MM/AAAA-MM-DD-<projeto>.md`, com uma seção por sessão. Nunca reescreva seções anteriores.

   ```markdown
   ## HH:MM · Título curto da sessão
   - Objetivo:
   - Feito:
   - Decisões: links para as páginas da wiki
   - Wiki atualizada: títulos dos artigos, ou "nada durável"
   - Specs: consultadas, propostas criadas e divergências
   - Pendências:
   - Próxima ação:
   - Commits: hashes, se houver
   ```

2. **Cartão.** Atualize `Projects/<projeto>.md`. Se não existir, crie-o neste formato:

   ```markdown
   # <projeto>

   > Repositório: nome ou URL remota
   > Wiki: caminho relativo ao projeto ou repositório da wiki
   > Specs: por exemplo, openspec/specs
   > Atualizado: AAAA-MM-DD

   ## Estado atual
   ## Pendências
   ## Próxima ação
   ## Sessões recentes
   - [AAAA-MM-DD · Título](../Sessions/AAAA-MM/AAAA-MM-DD-projeto.md)
   ```

   Substitua estado, pendências e próxima ação pelos atuais e mantenha as cinco sessões mais recentes na lista.

3. **Índice.** Atualize ou crie a linha do projeto em `INDEX.md`:

   ```markdown
   | Projeto | Estado | Última sessão | Wiki |
   |---|---|---|---|
   | [projeto](Projects/projeto.md) | uma linha | AAAA-MM-DD | caminho |
   ```

## Regras

- **Nível de resumo.** Registre o suficiente para retomar e localizar o detalhe na wiki. Sem código, credenciais, tokens, dados pessoais ou conteúdo institucional restrito. Em projetos institucionais, descreva em alto nível e aponte os títulos da wiki.
- **Caminhos.** A pasta pode ser sincronizada entre computadores: prefira caminhos relativos ao projeto e evite caminhos absolutos de uma máquina.
- **Um escritor por vez.** Com vários agentes, só o responsável pela integração escreve na central. Os demais devolvem sugestões.
- **Autoria.** Texto neutro, sem atribuir autoria a modelos, agentes ou ferramentas.
- **Git.** Não faça commit, pull nem push da pasta central sem pedido. Para preparar a sincronização, o usuário usa o `scripts/sync.sh` do ai-dotfiles.
