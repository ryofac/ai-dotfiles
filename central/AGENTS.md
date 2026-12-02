# Protocolo da pasta AI central

Esta pasta é a primeira etapa da memória de IA deste computador. Ela registra, ao fim de cada sessão de projeto, o que foi feito, o estado, as pendências e a próxima ação, e aponta para a wiki do projeto, que guarda o detalhe no padrão LLM Wiki de Karpathy.

## Estrutura

- `INDEX.md`: uma linha por projeto, com estado, última sessão e wiki.
- `Projects/<projeto>.md`: cartão do projeto, com estado atual, pendências, próxima ação e sessões recentes.
- `Sessions/AAAA-MM/AAAA-MM-DD-<projeto>.md`: diário. Uma seção por sessão; seções anteriores nunca são reescritas.
- `Inbox/`: entradas ainda sem destino.
- Pastas pessoais, como `Research/`, `Reviews/` e `Learning/`, seguem os próprios protocolos quando existirem.

Os formatos de diário, cartão e índice estão na skill `central-memory`.

## Fluxo

- **Início de sessão:** `INDEX.md`, depois o cartão do projeto, depois a wiki do projeto e, por fim, as specs.
- **Fim de sessão:** primeiro a wiki do projeto, depois o diário, o cartão e o índice desta pasta (skill `project-handoff`).

## Regras

- Só resumos e ponteiros. Sem código, credenciais, tokens, dados pessoais ou conteúdo institucional restrito.
- Prefira caminhos relativos ao projeto; esta pasta pode ser sincronizada entre computadores.
- Um escritor por vez. Com vários agentes, só o responsável pela integração escreve aqui.
- Texto neutro, sem atribuir autoria a modelos, agentes ou ferramentas.
- Commit, pull e push só a pedido do usuário.
