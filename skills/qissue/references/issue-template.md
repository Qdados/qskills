# Issue Template & Authoring Reference

## Standard Labels

### Delivery Format Labels (1 required per issue)

| Formato da entrega | Label | Hex Color | Description |
| :--- | :--- | :--- | :--- |
| `Sistema` | `sistema` | `1D76DB` | Demanda de sistema ou aplicação web/interna |
| `Automação` | `automacao` | `0E8A16` | Demanda de automação de processo, script ou integração |
| `Dashboard` | `dashboard` | `5319E7` | Demanda de painel analítico ou relatório visual |

### Category / Type Labels (auto-categorized by AI on creation)

| Categoria | Label | Hex Color | Description |
| :--- | :--- | :--- | :--- |
| Nova funcionalidade | `feat` | `0075CA` | Nova funcionalidade ou entrega de produto |
| Automação / Sync / Cron | `auto` | `0E8A16` | Automação, pipeline de sincronização ou job agendado |
| Correção de bug | `fix` | `D73A4A` | Correção de erro ou comportamento inesperado |
| Documentação | `docs` | `0052CC` | Documentação, README, templates ou guias |
| Refatoração / Migração | `refactor` | `FBCA04` | Refatoração técnica ou migração de arquitetura |
| Infra / Config / Setup | `config` | `BFDADC` | Configuração, infraestrutura, CI/CD, auth ou setup |
| Issue Pai (agrupadora) | `epic` | `3E4B9E` | Issue principal que agrupa sub-issues |

### Size Labels & Project Field (`PP` – `GG`, 1 required per issue — use only the letter, never `size:`)

| Size | Label | Hex Color | Duração / Critério |
| :--- | :--- | :--- | :--- |
| `PP` | `PP` | `2EA44F` | Algumas horas (até meio dia) — ajuste pontual, config rápida, doc, bug simples |
| `P` | `P` | `1D76DB` | 1 dia útil — feature pequena isolada, endpoint simples, setup inicial |
| `M` | `M` | `FBCA04` | 2 a 3 dias úteis — feature completa (back + front + testes), integração média |
| `G` | `G` | `D93F0B` | 4 a 5 dias úteis (~1 semana) — módulo complexo, migração 1:1 com múltiplas telas/APIs (**quebra obrigatória em sub-issues**) |
| `GG` | `GG` | `B60205` | > 1 semana (6+ dias) — épico / entrega grande (**quebra obrigatória em sub-issues**) |

### Dependency & Parallelization Section (required when split into sub-issues)

In the **parent issue**, add a table right under the sub-issue list:
```markdown
## 🔀 Mapa de Dependências e Paralelismo
| Card | Size | Depende de | Pode rodar em paralelo com |
| :--- | :---: | :--- | :--- |
| `#2` — ... | `P` | Nenhuma *(iniciar agora)* | — |
| `#3` — ... | `G` | `#2` | `#4` |
```
In each **sub-issue**, include in `## 📋 Metadados`:
```markdown
- **Depende de:** Nenhuma *(liberado para iniciar)* | `#<num>`
- **Pode rodar em paralelo com:** `#<num>` | —
- **Libera:** `#<num>` | —
```

## Issue Markdown Template

Use subtle, professional emojis **only** on section headers:

```markdown
## 📋 Metadados
- **Solicitante:** <Nome Completo> (<email@dominio.com>)
- **Setor:** <Setor / Área>
- **Formato da entrega:** <Sistema | Automação | Dashboard>

## 🎯 Contexto e Objetivo
<Resumo direto do cenário atual (incluindo processo manual, se houver) e do objetivo da entrega.>

## 📌 Requisitos Funcionais
- **RF01:** <Requisito claro, fechado e sem ambiguidade>
- **RF02:** <Requisito claro, fechado e sem ambiguidade>

## ⚙️ Especificação Técnica
- **Entradas:** <fontes de dados, arquivos, endpoints, parâmetros e campos obrigatórios>
- **Regras de negócio e transformações:** <lógica determinística, cálculos, filtros, validações e tratamento de exceções>
- **Saídas:** <formato exato, estrutura de colunas/abas/telas, nomenclatura e destino>
- **Integrações e restrições:** <sistemas envolvidos, autenticação, permissões, performance ou limites conhecidos>

## 🚫 Fora de Escopo
- <Item explicitamente excluído desta demanda para evitar escopo extra>

## ✅ Critérios de Aceite
<!-- Incluir tantos critérios quantos forem necessários para cobrir todos os requisitos, regras de negócio, saídas e casos de borda -->
- [ ] <Condição verificável + resultado esperado objetivo>
- [ ] <...>

## 🧪 Roteiro de Testes e Validação
- **Testes unitários:** <casos obrigatórios cobrindo regras de negócio, cálculos, transformações, validações e casos de borda>
- **Teste de regressão:** <fluxos e funcionalidades existentes que devem ser retestados para garantir zero quebra — obrigatório para novas features ou alterações em sistemas existentes>
- **Validação no browser:** <roteiro passo a passo no navegador real: tela/rota, ações do usuário, verificação visual/download e ausência de erros no console/network — informar `N/A` com justificativa apenas se não houver interface web>
- **Teste de usabilidade:** <verificação de clareza do fluxo, feedbacks de carregamento/sucesso/erro, consistência visual sem redundâncias e facilidade de uso para o usuário final>

## 🛡️ Revisão Adversarial (Fechamento)
<!-- Executar por último tentando ativamente quebrar a entrega antes de marcar como concluída -->
- [ ] <Cenário adverso específico da demanda: entradas vazias, malformadas, fora do padrão ou volume extremo>
- [ ] <Checagem de segurança, permissões, tratamento de falhas e efeitos colaterais em fluxos existentes>
- [ ] <Auditoria final ponto a ponto contra todos os `RF*` e critérios de aceite, sem desvios de escopo>
```

## AI-to-AI Quality Guidelines

Write every section so another AI agent can execute directly from the issue:

1. **No vague verbs:** replace "melhorar", "otimizar", or "formatar bonito" with concrete rules (column names, data types, exact file extensions, HTTP status codes, UI triggers).
2. **Format-specific technical details:**
   - **Sistema:** telas/rotas, perfis de acesso, modelo de dados, validações e fluxos de erro.
   - **Automação:** gatilho (manual, agendado/cron, webhook), origem/destino dos dados, idempotência, logs e comportamento em falha.
   - **Dashboard:** métricas/KPIs com fórmula exata, granularidade temporal, filtros (dropdowns), fonte de atualização e periodicidade.
3. **Testable acceptance criteria (no fixed count):** include **as many criteria as necessary** so every functional requirement, business rule, output format, and failure/edge case has at least one objective pass/fail check (e.g., *"Ao clicar em Exportar, gera arquivo `.xlsx` com abas `X` e `Y` contendo os valores finais sem fórmulas quebradas"*).
4. **Concrete test plan & adversarial closure:** never leave generic boilerplate in `Roteiro de Testes e Validação` or `Revisão Adversarial` — list the exact unit test targets, existing regression flows, browser steps, usability checks, and adversarial break scenarios specific to the demand.
