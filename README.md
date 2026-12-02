# ai-dotfiles

Repositório de configurações reutilizáveis para Hermes, Codex, Antigravity e ferramentas auxiliares, preparado para compartilhar somente arquivos selecionados entre computadores. Os scripts usam `$HOME`, então funcionam com nomes de usuário diferentes.

## Como os agentes trabalham

Os agentes são genéricos: cada um mantém sua especialidade e serve a qualquer projeto. A memória tem duas etapas:

| Etapa | Onde | O que guarda | Quando é atualizada |
|---|---|---|---|
| 1. Pasta AI central | No computador: `$AI_CENTRAL_DIR`, padrão `~/Works/llm-knowledge/AI` | Visão entre projetos: diário de sessões, cartão de cada projeto (estado, pendências, próxima ação) e índice | Ao fim de cada sessão de projeto |
| 2. Wiki do projeto | Junto ao projeto, no padrão LLM Wiki de Karpathy: `raw/` imutável, `wiki/`, `index.md` e `log.md` | Conhecimento durável do projeto, com evidências | Quando a sessão gera conhecimento durável |

1. **Leitura:** pasta central (skill `central-memory`), depois a wiki do projeto (skill `project-wiki`) e, por fim, as specs (skill `project-specs`), usadas como contrato.
2. **Fechamento de cada sessão** (skill `project-handoff`): primeiro a wiki, se houve conhecimento durável; depois o diário, o cartão e o índice da pasta central, com links para a wiki. Com vários agentes, só o responsável pela integração escreve nas duas; os outros devolvem sugestões.
3. **Specs estabelecidas não mudam sem autorização expressa.** Mudança de comportamento entra como proposta. Editar spec estabelecida, aplicar deltas ou arquivar mudanças exige um pedido do usuário que nomeie a spec ou a mudança.
4. **Sem autoria de IA.** Nenhum agente adiciona `Co-authored-by`, `Generated with`, assinaturas ou menções a modelos e agentes como autores em commits, PRs, issues, código, documentação ou wiki, nem altera a identidade do Git. Desligue também a atribuição automática nas ferramentas que a oferecem.

A central guarda só resumos e ponteiros; o detalhe, inclusive o institucional, fica na wiki do projeto. A wiki é localizada nesta ordem: caminho do cartão na central ou do `AGENTS.md` do projeto, `wiki/index.md` na raiz, `docs/wiki/index.md` e um repositório `<projeto>-wiki` ou `*-wiki` ao lado do projeto. Sem wiki, o agente pergunta antes de criar uma.

## Estrutura

```text
ai-dotfiles/
├── codex/                 # Instruções, agentes e configuração de referência
├── antigravity/           # Agentes Markdown para Antigravity e formatos compatíveis
├── central/               # Protocolo e índice iniciais da pasta AI central
├── hermes/                # Perfis SOUL.md
├── herdr/                 # Arquivo de configuração de referência
├── scripts/               # Exportar, restaurar, sincronizar e conferir
├── shell/                 # Integração Codex–Herdr
├── skills/                # Skills personalizadas completas
├── .gitignore
└── README.md
```

Por padrão, os scripts detectam a raiz do repositório a partir do próprio caminho do script, então o clone pode ficar em qualquer diretório. A pasta AI central fica em `~/Works/llm-knowledge/AI` por padrão; `AI_CENTRAL_DIR` ou `KNOWLEDGE_DIR` mudam o local. `AI_DOTFILES_DIR` continua disponível para sobrescrever a detecção quando necessário.

## Requisitos

- Bash e Git.
- `rsync` no computador de origem para exportar skills.
- Hermes, Codex ou Antigravity instalados para usar seus perfis e agentes.
- Skill de terceiros `karpathy-llm-wiki` (origem `astro-han/karpathy-llm-wiki`) em `~/.agents/skills/`. A `project-wiki` funciona sem ela, mas usa seus modelos e o verificador `check_evidence.py` quando existe. `status.sh` avisa se faltar.
- Opcionais: CLI `openspec` para ler specs OpenSpec; `rtk` para reduzir a saída de comandos; Chrome DevTools MCP para o designer no Codex (veja `codex/mcp-browser.toml`).
- Pasta AI central em `~/Works/llm-knowledge/AI`. Se a base `~/Works/llm-knowledge` é sincronizada por Git, clone-a primeiro e depois rode `scripts/init-central.sh`, que cria só o que faltar.

## Tutorial: exportar no computador de origem

1. Confira o estado local:

   ```bash
   git -C ~/ai-dotfiles status -sb
   git -C ~/Works/llm-knowledge status -sb
   ```

2. Rode a exportação:

   ```bash
   ~/ai-dotfiles/scripts/export.sh
   ```

3. O script copia apenas os `SOUL.md` dos perfis listados em `scripts/lists.sh`, `~/.codex/AGENTS.md`, `~/.codex/RTK.md`, os arquivos `~/.codex/agents/*.toml`, os agentes do Antigravity e as skills personalizadas listadas em `scripts/lists.sh`. Itens ausentes são ignorados com aviso. Arquivos idênticos não são recopiados. Antes de sobrescrever um arquivo diferente, pede confirmação e faz backup com data e hora.

4. Revise as diferenças:

   ```bash
   ~/ai-dotfiles/scripts/status.sh
   git -C ~/ai-dotfiles status --short
   git -C ~/ai-dotfiles diff
   git -C ~/ai-dotfiles diff --cached
   ```

5. Para preparar alterações do vault e deste repositório para revisão, rode `sync.sh`:

   ```bash
   ~/ai-dotfiles/scripts/sync.sh
   git -C ~/Works/llm-knowledge diff --cached
   git -C ~/ai-dotfiles diff --cached
   ```

   O script pergunta separadamente antes de preparar somente `AI/` em `knowledge` e `.gitignore`, `codex/`, `antigravity/`, `hermes/`, `skills/`, `shell/`, `scripts/` e `README.md` em `ai-dotfiles`.

6. Depois de revisar, faça commit/pull/push manualmente. Exemplo:

   ```bash
   git -C ~/ai-dotfiles commit -m "Atualiza configurações dos agentes"
   git -C ~/ai-dotfiles pull --rebase
   git -C ~/ai-dotfiles push
   ```

   Os scripts não criam commits nem acessam remotos. Repita no `knowledge` somente se ele tiver mudanças; resolva conflitos antes de continuar.

## Tutorial: restaurar no segundo computador

Antes de atualizar, confira e preserve alterações locais que ainda sejam necessárias. Se os repositórios estiverem prontos:

```bash
git -C ~/Works/llm-knowledge pull --ff-only
git -C ~/ai-dotfiles pull --ff-only
~/ai-dotfiles/scripts/restore.sh
~/ai-dotfiles/scripts/status.sh
```

`restore.sh` instala arquivos em `~/.hermes/skills/`, `~/.hermes/profiles/`, `~/.codex/AGENTS.md`, `~/.codex/RTK.md`, `~/.codex/agents/`, `~/.gemini/config/agents/`, `~/.agents/skills/` e `~/.gemini/config/skills/`. Pede confirmação antes de criar ou substituir cada arquivo e salva backup antes de sobrescrever. Não apaga arquivos locais excedentes. Não restaura `config.toml`, credenciais nem históricos.

## Para que serve cada script

| Script | Função | Efeito |
|---|---|---|
| `export.sh` | Exportar perfis, agentes e skills do computador para o repositório. | Cria/atualiza cópias versionadas; confirma sobrescrita e salva backup. |
| `restore.sh` | Aplicar cópias do repositório nos diretórios locais de Hermes, Codex e Antigravity. | Confirma instalação/substituição e salva backup. |
| `sync.sh` | Preparar alvos limitados no índice Git para revisão. | Executa `git add` seletivo após confirmação; sem commit ou operação remota. |
| `status.sh` | Mostrar estado Git, comparar arquivos locais compartilháveis e conferir a pasta central e as dependências. | Somente leitura. |
| `init-central.sh` | Criar a estrutura da pasta AI central (`AGENTS.md`, `INDEX.md`, `Projects/`, `Sessions/`, `Inbox/`). | Cria só o que falta, após confirmação; nunca sobrescreve. |

Confirmações têm padrão negativo. `export.sh --yes` e `restore.sh --yes` aceitam todas as substituições sem perguntar; use apenas após conferir os destinos. Backups continuam sendo criados ao sobrescrever.

Para checkout ou vault em outro local, use `AI_DOTFILES_DIR` e `KNOWLEDGE_DIR`:

```bash
AI_DOTFILES_DIR="$HOME/repos/ai-dotfiles" KNOWLEDGE_DIR="$HOME/repos/llm-knowledge" \
  "$HOME/repos/ai-dotfiles/scripts/status.sh"
```

## Perfis Hermes (`hermes/`)

Cada pasta contém um `SOUL.md`, com identidade e comportamento do perfil. Todos terminam com as mesmas regras comuns: memória em duas etapas, specs estabelecidas, autoria, isolamento e Git.

- `assistant`: organização, prioridades e decisões entre projetos.
- `designer`: interface, experiência, design system, acessibilidade e verificação no navegador.
- `learning-mentor`: ensino adaptativo e aplicação prática do conhecimento.
- `project-manager`: gestão técnica, dependências e continuidade de projetos.
- `researcher`: pesquisa técnica, registrada pelo fluxo de ingest da wiki.
- `reviewer`: revisão de documentos, requisitos, specs e regras de negócio.
- `tech-lead`: execução e orquestração de features ponta a ponta com vários agentes.

A exportação limita-se ao `SOUL.md`; sessões, autenticação e bancos internos ficam locais.

## Agentes Codex (`codex/agents/`)

Arquivos TOML de subagentes especializados, restaurados para `~/.codex/agents/`. Cada um termina com as regras comuns: consultar memória central, wiki e specs, não editar a central nem a wiki (devolver sugestões), não alterar specs estabelecidas e não atribuir autoria à IA.

- `architect`: arquitetura, contratos e dependências.
- `business`: requisitos, regras e critérios de aceitação.
- `debugger`: diagnóstico e causa raiz.
- `designer`: interface, acessibilidade e responsividade, com o navegador pelo MCP `chrome-devtools`.
- `developer`: implementação limitada ao escopo.
- `qa`: testes, critérios e regressões.
- `researcher`: pesquisa e documentação técnica.
- `reviewer`: bugs, qualidade e regressões.
- `security`: auditoria defensiva de segurança.

As regras globais para a sessão principal ficam em `codex/AGENTS.md`. A disponibilidade depende da versão e configuração local do Codex. O script não altera `~/.codex/config.toml`.

## Agentes Antigravity (`antigravity/agents/`)

Cada arquivo Markdown usa frontmatter YAML com `name`, `description`, `mainAgent` e `subagent`; o corpo contém as instruções do agente. São os mesmos nove agentes do Codex, adaptados para esse formato e mantidos como fonte independente. O `designer` usa o navegador do Antigravity. Não são definidos `tools`, permissões nem modelo no frontmatter, para evitar assumir capacidades ou configurações específicas da instalação.

`restore.sh` instala esses agentes em `~/.gemini/config/agents/`, onde ficam disponíveis globalmente no Antigravity. `export.sh` e `status.sh` também sincronizam e comparam esse diretório local. Os arquivos são compatíveis com o Antigravity, não um formato universal; outras ferramentas podem exigir adaptação.

Os perfis Hermes não são convertidos automaticamente, pois citam ferramentas específicas do Hermes e do Herdr.

## Skills (`skills/`)

Os diretórios incluem `SKILL.md` e podem conter auxiliares. São instalados em `~/.agents/skills/` para ferramentas compatíveis com Agent Skills e em `~/.gemini/config/skills/` para uso global no Antigravity (app e CLI). As listas ficam em `scripts/lists.sh`.

Comuns, instaladas também no Hermes padrão e em todos os perfis:

- `central-memory`: ler e atualizar a pasta AI central (diário, cartões e índice).
- `project-wiki`: localizar, consultar, atualizar e revisar a wiki do projeto no padrão LLM Wiki de Karpathy.
- `project-specs`: localizar e respeitar specs; mudanças só por proposta ou com autorização expressa.
- `project-handoff`: fechar cada sessão de projeto, primeiro na wiki e depois na central.
- `personal-commit`: preparar mensagens e criar commits no padrão pessoal de Xamã, sem atribuição de IA.

Do perfil `tech-lead`:

- `bug-investigation`: reproduzir e investigar bugs antes de corrigir.
- `feature-development`: planejar, implementar e validar funcionalidades.
- `full-review`: revisão de qualidade, segurança, negócio, specs, interface e testes.
- `multi-agent-team`: coordenar agentes independentes no Herdr.
- `project-onboarding`: ligar um projeto à sua wiki, às suas specs e à pasta central e preparar o `AGENTS.md`.
- `tech-lead-orchestration`: orquestrar features com descoberta dinâmica de agentes, wiki, specs e `personal-commit`.

Do perfil `designer`:

- `ui-design`: analisar, propor e especificar interfaces a partir do design system e da acessibilidade.
- `browser-check`: inspecionar a aplicação no navegador, com capturas, console, rede e acessibilidade.

Depois da restauração, abra uma nova sessão da ferramenta.

A exportação usa `rsync` e exclui padrões comuns de dados locais, como `.env`, `credentials/`, `secrets/`, sessões, históricos, bancos, chaves e caches. Filtros por nome não substituem a revisão do conteúdo.

## Outros arquivos

- `codex/AGENTS.md`: regras globais do Codex, instaladas em `~/.codex/AGENTS.md`: memória em duas etapas, specs, autoria, commits e RTK opcional.
- `codex/RTK.md`: orientação para o utilitário RTK, instalada em `~/.codex/RTK.md`. Só vale se o `rtk` estiver instalado.
- `central/`: `AGENTS.md` (protocolo) e `INDEX.md` iniciais da pasta AI central, usados por `init-central.sh`.
- `codex/mcp-browser.toml`: trecho de referência para dar ao Codex acesso ao Chrome pelo Chrome DevTools MCP. Não é instalado; copie para o `config.toml` local.
- `shell/codex-herdr.sh`: define a função `codex`, que usa `codex --no-daemon` quando `HERDR_ENV=1`. Não é carregada automaticamente. Para Zsh, adicione ao `~/.zshrc`:

  ```zsh
  source "$HOME/ai-dotfiles/shell/codex-herdr.sh"
  ```

  Abra outro terminal ou rode `source ~/.zshrc`. Para desfazer, remova essa linha.

- `codex/config.toml` e `herdr/config.toml`: referências que os scripts não instalam. Configurações podem conter caminhos absolutos, projetos confiáveis, servidores MCP ou preferências de uma máquina. **O `codex/config.toml` deste repositório contém referências específicas do computador em que foi preparado; não o copie sem revisar e adaptar.** A configuração local permanece em `~/.codex/config.toml`.
- `.gitignore`: ignora padrões comuns de credenciais, bancos, históricos, temporários e chaves; não remove arquivos já rastreados.

## Segurança e limites

- Nenhum filtro reconhece todo segredo possível. Examine `git diff` e `git diff --cached` antes de commit.
- Não sincronize documentos restritos, dados confidenciais, tokens, chaves privadas ou históricos profissionais.
- `sync.sh` prepara apenas a pasta `AI/` central em `knowledge` e `.gitignore`, `codex/`, `antigravity/`, `hermes/`, `skills/`, `shell/`, `scripts/` e `README.md` neste repositório.
- `sync.sh` não executa commit, pull, push ou merge.
- Configurações locais `config.toml` não são exportadas nem restauradas.

## Solução de problemas

- **Repositório não encontrado:** use `~/ai-dotfiles` ou defina `AI_DOTFILES_DIR`.
- **`rsync` ausente:** instale no computador de origem; é necessário para exportar skills.
- **Perfil, agente ou skill ausente:** o script não inventa conteúdo; confira se existe na origem.
- **`pull --ff-only` falha:** preserve alterações e resolva a divergência antes de atualizar; não force o pull.
- **Desfazer restauração:** recupere o `*.backup-AAAAmmdd-HHMMSS` junto ao arquivo de destino, após conferir seu conteúdo.

## Manutenção

Se mudar a lista de perfis ou skills, atualize somente `scripts/lists.sh`, revise os alvos de `sync.sh` e ajuste este README. Valide a sintaxe dos scripts com:

```bash
for script in ~/ai-dotfiles/scripts/*.sh; do bash -n "$script" || exit 1; done
NaN
Teste mudanças de escopo usando diretórios temporários antes de aplicá-las às configurações reais.
