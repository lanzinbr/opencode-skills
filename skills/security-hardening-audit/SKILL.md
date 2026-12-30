---
name: security-hardening-audit
description: Audita codigo, configs, fluxos de auth, segredos e APIs em busca de vulnerabilidades e correcoes. Use quando o usuario pedir revisao de seguranca, checks OWASP, hardening, permissoes ou modelagem de ameacas.
---
# security-hardening-audit
## Resumo
Identifica riscos de seguranca de alto impacto, valida fronteiras de confianca e entrega patches concretos de remediacao.
## Quando Usar
- Revisar autenticacao, tokens, webhooks, uploads ou execucao de comandos/SQL
- Conferir uso de variaveis de ambiente, CORS, rate limits e menor privilegio
- Preparar um projeto para deploy publico
## Passos
1. Mapeie ativos, pontos de entrada, credenciais e fronteiras de confianca.
2. Verifique injecao, quebra de auth/acesso, SSRF, desserializacao insegura e vazamento de segredos.
3. Classifique achados por explorabilidade e raio de impacto (Critico, Alto, Medio, Baixo).
4. Entregue correcoes minimas de codigo/config e checks de verificacao para cada achado.
5. Confirme mascaramento de logs para que tokens e PII nao entrem em stdout ou erros.
## Armadilhas Comuns
- Nunca deixe segredos de fallback hardcoded nem flags de bypass de debug em producao.
- Valide e autorize no servidor mesmo quando o cliente ja filtra.
