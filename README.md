# Qcreate-issue (`/qissue`)

Skill da **Qdados** para transformar pedidos e demandas de negócio em especificações técnicas **IA → IA** e publicar diretamente como GitHub Issues via `gh`.

## O que a skill faz

- Coleta e valida os dados obrigatórios antes de criar a demanda (sempre pergunta o que faltar):
  - **Solicitante** (nome completo e e-mail)
  - **Setor**
  - **Formato da entrega** (`Sistema`, `Automação` ou `Dashboard`)
  - **Contexto, objetivo e regras críticas**
  - **Repositório destino** (padrão na org `Qdados`)
- Gera uma especificação técnica determinística de **IA para IA**, com requisitos funcionais, entradas/saídas, fora de escopo, **tantos critérios de aceite testáveis quantos forem necessários**, **roteiro de testes e validação** (unitário, regressão para novas features, validação no browser e usabilidade) e fechamento com **revisão adversarial**.
- Publica diretamente no GitHub via `gh issue create`, criando/aplicando a label correspondente ao formato (`sistema`, `automacao` ou `dashboard`).

## Instalação

Via CLI de skills:

```bash
npx skills add https://github.com/Qdados/qissues --skill qissue
```

Ou manualmente no Antigravity (global): copie `skills/qissue/` para `~/.gemini/config/skills/qissue/`.

## Uso

No Antigravity CLI, rode `/skills reload` (ou abra uma nova conversa) e acione com:

```text
/qissue <descrição da demanda>
```

### Pré-requisito

GitHub CLI (`gh`) autenticado (`gh auth login`).
