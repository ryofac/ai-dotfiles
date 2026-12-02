---
name: browser-check
description: Inspeciona aplicações web no navegador disponível no ambiente. Navega, captura telas em várias larguras, lê console e rede e verifica acessibilidade básica. Use para validar interfaces, reproduzir problemas visuais e coletar evidências de design ou QA.
---

# Verificação no navegador

## Ferramenta

Use a ferramenta de navegador disponível na sessão, nesta ordem:

1. MCP `chrome-devtools`, no Codex ou em outra ferramenta com MCP.
2. Navegador da própria ferramenta, como o do Antigravity ou as ferramentas de navegador do Hermes.
3. Playwright, se já estiver instalado no projeto.

Se nenhuma estiver disponível, informe e indique como habilitar (veja `codex/mcp-browser.toml` no ai-dotfiles). Não instale pacotes globais sem autorização.

## Procedimento

1. Confirme a URL: ambiente local, de desenvolvimento, de homologação ou fornecida pelo usuário.
2. Para cada tela do escopo:
   - capture a tela nas larguras combinadas, por padrão 360, 768 e 1280 px;
   - percorra os estados relevantes: vazio, carregando, erro e interações principais;
   - leia erros e avisos do console e requisições com falha;
   - verifique foco, navegação por teclado, contraste e nomes acessíveis, usando a árvore de acessibilidade quando a ferramenta oferecer.
3. Salve as capturas numa pasta temporária ou indicada pelo usuário. Não as coloque em `raw/` nem no código sem pedido.
4. Relate o que foi verificado, o que não foi e as evidências: captura, URL e mensagem de console.

## Limites

- Não use produção sem autorização expressa.
- Não envie formulários com dados reais, não faça compras e não altere dados persistentes sem autorização.
- Não digite senhas reais; peça ao usuário que faça o login quando necessário.
- Não salve cookies, tokens ou capturas com dados pessoais em repositórios.
