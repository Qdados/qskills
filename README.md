# Qdados Skills — Starter Pack

Starter pack oficial de skills de IA da **Qdados**, reunindo nossas **skills próprias** (versionadas neste repositório em `skills/`) e o catálogo de **skills externas** instaladas via `npx`.

---

## Estrutura do Repositório

```text
qskills/
├── README.md                          # Catálogo completo (próprias + externas) e guia de instalação
├── skills/                            # Skills próprias da Qdados (descobertas via `npx skills add`)
│   └── qissue/                        # /qissue (Qcreate-issue)
│       ├── SKILL.md
│       └── references/
│           └── issue-template.md
└── scripts/
    └── install-starter-pack.ps1       # Instala todas as skills do Starter Pack (Windows)
```

---

## 1. Skills Próprias (`skills/`)

| Skill | Comando | O que faz | Instalação (`npx`) |
| :--- | :--- | :--- | :--- |
| **Qcreate-issue** | `/qissue` | Transforma demandas em especificações técnicas IA → IA (`Sistema`, `Automação` ou `Dashboard`), inclui roteiro de testes (unitário, regressão, browser, usabilidade) e revisão adversarial, e publica direto como GitHub Issue via `gh` | `npx skills add https://github.com/Qdados/qskills --skill qissue` |

### Como adicionar uma nova skill própria
1. Crie a pasta `skills/<nome-da-skill>/` com um `SKILL.md` (frontmatter com `name` em minúsculas e `description` clara) e, se precisar, `references/` ou `scripts/`.
2. Adicione a skill na tabela acima e na lista de `scripts/install-starter-pack.ps1`.

---

## 2. Skills Externas (`npx`)

| Skill | Origem | Para que usamos | Instalação (`npx`) |
| :--- | :--- | :--- | :--- |
| **brainstorming** | `obra/superpowers` | Alinhar escopo, abordagem e design antes de construir algo novo | `npx skills add https://github.com/obra/superpowers --skill brainstorming` |
| **find-skills** | `vercel-labs/skills` | Descobrir e instalar novas skills sob demanda | `npx skills add https://github.com/vercel-labs/skills --skill find-skills` |
| **ui-taste** / **ios-design** | `uizze.sh` | Melhorar qualidade visual, UI/UX web e iOS sem UI slop | `npx skills add https://uizze.sh/` |

---

## Instalação Rápida (Starter Pack completo)

### Opção 1 — Copiar e colar no terminal

```powershell
# Skills próprias (Qdados)
npx skills add https://github.com/Qdados/qskills --skill qissue

# Skills externas
npx skills add https://github.com/obra/superpowers --skill brainstorming
npx skills add https://github.com/vercel-labs/skills --skill find-skills
npx skills add https://uizze.sh/
```

### Opção 2 — Script no Windows

```powershell
git clone https://github.com/Qdados/qskills.git
cd qskills
.\scripts\install-starter-pack.ps1
```

> Depois de instalar, rode `/skills reload` no Antigravity CLI (ou abra uma nova conversa). Para usar `/qissue`, autentique o GitHub CLI com `gh auth login`.
