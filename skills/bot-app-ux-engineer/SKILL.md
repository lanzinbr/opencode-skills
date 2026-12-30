---
name: bot-app-ux-engineer
description: Projeta fluxos, comandos, paineis, estados de erro e experiencia de usuario para bots (ex.: Discord) e aplicativos focados em clareza e velocidade. Use quando o usuario pedir UX de bot, comandos, embeds, onboarding de app, notificacoes ou fluxos de tela.
---
# bot-app-ux-engineer
## Resumo
Estrutura interacoes de bots e aplicativos para serem diretas, previsiveis e faceis de usar, evitando telas poluídas ou comandos confusos.
## Quando Usar
- Desenhar comandos, menus, modals, filas e respostas de bots
- Organizar onboarding, permissoes, feedbacks de carregamento e telas de erro em apps
- Reduzir atrito em fluxos repetitivos ou configuracoes
## Passos
1. Mapeie a tarefa principal em 1-3 passos e corte menus ou etapas que nao ajudam na decisao.
2. Padronize nomes de acoes, textos curtos e hierarquia visual (titulo, dado principal, acao).
3. Defina feedbacks de estado (processando, sucesso, bloqueio por permissao, timeout) com linguagem humana.
4. Garanta saidas seguras contra spam, duplicidade de clique e limites de tamanho de mensagem/tela.
5. Revise o fluxo ponta a ponta com um cenario de erro real antes de fechar o layout.
## Armadilhas Comuns
- Encher embeds ou telas de emoji, borda decorativa e texto longo esconde a informacao critica.
- Permitir acoes destrutivas sem confirmacao clara gera suporte desnecessario.
