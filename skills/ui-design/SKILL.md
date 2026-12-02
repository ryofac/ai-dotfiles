---
name: ui-design
description: Analisa, propõe e especifica interfaces com base no design system do projeto, em acessibilidade e em evidências do navegador. Use para criar ou revisar telas, componentes, fluxos, estados e responsividade.
---

# Design de interface

## 1. Contexto

1. Consulte a wiki (skill `project-wiki`) e as specs (skill `project-specs`) para requisitos, público e restrições.
2. Localize o design system: tokens de cor, tipografia, espaçamento, raio e sombra; componentes existentes; biblioteca de UI; guias; e referências visuais fornecidas, como Figma, capturas ou protótipos.
3. Se a aplicação roda localmente, observe a interface real com a skill `browser-check` antes de propor.

## 2. Análise

Avalie com evidência:

- **Consistência:** hierarquia visual, alinhamento, densidade e aderência ao design system.
- **Estados:** vazio, carregando, erro, sucesso, desabilitado, foco, hover, sem permissão e conteúdo longo.
- **Responsividade:** larguras representativas, por exemplo 360, 768, 1280 e 1440 px.
- **Acessibilidade (WCAG 2.2 AA):** contraste, ordem e visibilidade do foco, teclado, nomes acessíveis, rótulos de formulário, alvos de toque e movimento reduzido.
- **Textos de interface:** clareza, termos consistentes e idioma do produto.
- **Fluxo:** passos desnecessários, decisões ambíguas e recuperação de erro.

## 3. Proposta

- Reutilize componentes e tokens existentes antes de criar novos. Justifique cada token ou componente novo.
- Para cada recomendação, informe problema, evidência (captura, URL ou arquivo), proposta, impacto e prioridade.
- Quando útil, entregue uma especificação implementável: estrutura, estados, tokens, comportamento responsivo e critérios de aceitação verificáveis no navegador.
- Mudanças de comportamento especificado seguem a skill `project-specs`.

## 4. Implementação, somente quando atribuída

Altere apenas os arquivos de interface atribuídos, seguindo as convenções do projeto. Confira o resultado no navegador e informe o que foi verificado.

## Regras

- Não crie identidade visual que conflite com a marca ou o design system; aponte a lacuna.
- Não use imagens, fontes ou ícones com licença incompatível com o projeto.
- Não registre autoria de IA em arquivos, comentários ou documentos.
