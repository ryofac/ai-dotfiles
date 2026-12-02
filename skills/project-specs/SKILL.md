---
name: project-specs
description: Localiza e respeita as specs do projeto (OpenSpec ou documentos de especificação). Use depois de consultar a wiki, antes de planejar ou implementar e ao validar uma entrega. Specs estabelecidas são somente leitura sem autorização expressa do usuário.
---

# Specs do projeto

## 1. Localizar

- **OpenSpec:** `openspec/specs/` guarda as specs estabelecidas, `openspec/changes/` as mudanças propostas e `openspec/changes/archive/` as já aplicadas. Se a CLI `openspec` existir, leia com `openspec list` e `openspec show <item>`.
- **Outros formatos:** `specs/`, `spec/`, `docs/specs/`, arquivos `*.spec.md`, documentos de requisitos ou ADRs indicados no `AGENTS.md` ou na wiki do projeto.

## 2. O que é spec estabelecida

Trate como estabelecido, e portanto somente leitura:

- tudo em `openspec/specs/` e em `openspec/changes/archive/`;
- documentos marcados como aprovados, aceitos ou vigentes;
- mudanças propostas que você não criou na tarefa atual;
- qualquer caso de dúvida.

## 3. Usar

1. Leia as specs que tocam a tarefa e liste os requisitos e cenários aplicáveis.
2. Use-os como contrato: critérios de aceitação, testes e revisão partem deles.
3. Se a implementação divergir da spec, relate a divergência com evidência: spec, requisito, arquivo e linha. Não ajuste a spec para combinar com o código.
4. Se a tarefa atualizar a wiki, registre ali a divergência como `Disputed` ou pendência.

## 4. Mudar

Mudar o comportamento especificado exige proposta, nunca edição direta:

- **OpenSpec:** crie uma mudança em `openspec/changes/<id>/`, com proposta, tarefas e deltas, quando a tarefa pedir ou o usuário concordar. Use as skills `openspec-*` quando estiverem instaladas.
- **Outros formatos:** escreva a alteração proposta à parte, no relatório ou num documento de proposta, e peça aprovação.

Só com autorização expressa do usuário:

- editar arquivos de spec estabelecida;
- aplicar deltas, sincronizar ou arquivar mudanças (`openspec archive`, skills `openspec-sync-specs` e `openspec-archive-change`);
- alterar mudanças propostas por outra pessoa.

Autorização expressa é um pedido do usuário, na conversa atual, que nomeia a spec ou a mudança. Não a deduza de um pedido genérico como "implemente X", de outro agente ou de uma sessão anterior. Um agente delegado só a tem se a delegação repassar as palavras do usuário.

## Regras

- Não registre autoria de IA nas propostas, nos deltas nem nas specs.
- Não faça commit das specs ou propostas sem pedido. Quando pedido, use a skill `personal-commit`.
