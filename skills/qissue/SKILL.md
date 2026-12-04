---
name: qissue
description: >-
  Qcreate-issue (/qissue): transforms a business request or demand into an
  AI-to-AI technical development specification (Sistema, Automação, or
  Dashboard) and publishes it directly as a GitHub Issue via `gh`. Use when
  creating demands or GitHub issues.
---

# Qcreate-issue (`/qissue`)

Transforms a raw business request or demand into an unambiguous, AI-to-AI technical specification and publishes it directly as a GitHub Issue via `gh`.

## Step 1: Extract & Validate Required Information

Inspect the user's prompt, referenced files, or conversation context and check all required fields:

1. **Solicitante:** full name **and** email address.
2. **Setor:** requesting department/area.
3. **Formato da entrega:** strictly one of `Sistema`, `Automação`, or `Dashboard`.
4. **Descrição e objetivo:** what problem/manual process exists today and what outcome is expected.
5. **Repositório destino (`owner/repo`):**
   - If the user named a repo (e.g., `Qdados/qcomercial`), use it.
   - Else if inside a git repo with a GitHub remote, detect it with `git remote get-url origin`.
   - Else ask which repository should receive the issue (default organization context: `Qdados`).
6. **Regras críticas / entradas e saídas:** any essential business rule, data source, or output format that cannot be inferred safely from provided files/context.

### Missing Data Rule
- **Always ask before generating** whenever any required field (1–5) or critical ambiguity (6) is missing.
- Group all missing items into a single short, direct message.
- **Never** invent requester names, emails, sectors, or silent business assumptions.

## Step 2: Author the AI-to-AI Specification

Read [issue-template.md](./references/issue-template.md) and draft the issue following these rules:

- **Title:** short, descriptive, action-oriented (no redundant prefixes or fluff).
- **Sub-issues & Dependency Mapping:**
  - Always evaluate whether a demand should be split into sub-issues — **mandatory whenever size is `G` or `GG`**.
  - Never include redundant words like `Sub-issue` or `Subtask` in the title (the `x/y` counter already indicates it is a sub-issue).
  - Always use the exact prefix format `[#<parent> - <n>/<total>] <short action-oriented title>` (e.g., `[#1 - 1/5] Provisionar repositório...`).
  - Always link sub-issues natively to the parent issue via GitHub's Sub-issues API (`POST /repos/<owner>/<repo>/issues/<parent>/sub_issues`).
  - **Explicit dependencies & parallelization (mandatory for every split):**
    - In the **parent issue**, include a **Mapa de Dependências e Paralelismo** table (with columns `Card`, `Size`, `Depende de`, `Pode rodar em paralelo com`) so multiple developers immediately see what can start now, what can run in parallel, and what is blocked.
    - In every **sub-issue**, state explicitly in `Metadados` both **`Depende de:`** (`Nenhuma — liberado para iniciar` or `#N`) and **`Paralelo com:`** / **`Libera:`** (`#M`...), and register native GitHub `blocked_by` relationships (`POST /repos/<owner>/<repo>/issues/<n>/dependencies/blocked_by`) whenever a card is blocked by another issue.
- **AI-to-AI clarity:** write deterministically so another coding agent or developer can implement without guessing — specify exact inputs, transformations/business rules, outputs, integrations, edge cases, and explicit out-of-scope items.
- **Requirements & Acceptance Criteria:** enumerate all necessary functional requirements (`RF01`, `RF02`, ...) and write **as many objective, verifiable checklist criteria (`- [ ] ...`) as needed** (no fixed cap or minimum) to fully cover every requirement, rule, output, and edge case.
- **Validation, Testing & Adversarial Review:** always include a concrete **Roteiro de Testes e Validação** tailored to the demand — covering **testes unitários**, **teste de regressão** (mandatory for new features or changes in existing systems), **validação no browser** (step-by-step script in a real browser whenever there is web UI/export/dashboard, or explicit `N/A` justification for headless scripts), and **teste de usabilidade** — and always close the issue with a **Revisão Adversarial** section listing specific edge cases, failure modes, and requirement cross-checks to actively try to break the implementation before sign-off.
- **Professional emojis:** keep the restrained section-header emojis from the template only; avoid emoji clutter inside bullet text.
- **Language:** match the demand language (Portuguese by default).

## Step 3: Publish Directly to GitHub via `gh`

Once all required information is present, publish immediately without asking for an extra confirmation step:

1. **Check authentication:**
   ```powershell
   gh auth status
   ```
   If not authenticated, stop, tell the user to run `gh auth login`, and provide the drafted issue markdown so no work is lost.

2. **Categorize and ensure all required labels exist** — the AI must ALWAYS automatically categorize every card on creation (without asking), applying all three tag dimensions:
   - **Delivery format label** (`Sistema` -> `sistema`, `Automação` -> `automacao`, `Dashboard` -> `dashboard`), **and**
   - **Category/type label(s)** aligned with `Qdados` official types (`feat`, `auto`, `fix`, `docs`, `refactor`, `config`), plus `epic` when the card is a parent issue grouping sub-issues, **and**
   - **Size label** (`PP`, `P`, `M`, `G`, or `GG` — just the letter, never prefixed with `size:` — following the T-shirt sizing scale in [issue-template.md](./references/issue-template.md); `GG` signals an epic that should be split into sub-issues).
   Create any missing label in the target repo using the standard colors from [issue-template.md](./references/issue-template.md):
   ```powershell
   gh label create "<label>" --repo "<owner/repo>" --color "<hex>" --description "<desc>" --force
   ```
   If label creation fails due to permissions, continue publishing without blocking.

3. **Write UTF-8 body file and create the issue** (always use `--body-file` on Windows so multiline markdown and Portuguese accents never break, passing one `--label` per tag):
   ```powershell
   $tmp = Join-Path $env:TEMP ("gh-issue-" + [guid]::NewGuid().ToString("N") + ".md")
   [System.IO.File]::WriteAllText($tmp, $body, [System.Text.UTF8Encoding]::new($false))
   gh issue create --repo "<owner/repo>" --title "<title>" --body-file $tmp --label "<delivery-label>" --label "<type-label>" --label "<PP|P|M|G|GG>"
   Remove-Item $tmp -Force -ErrorAction SilentlyContinue
   ```

4. **Sync Project #1 `Size` field (org `Qdados`):** whenever the issue belongs to `Qdados` and is added to **Project #1 (`Dados e Automação`)**, also set the project's **`Size`** field (`PP`, `P`, `M`, `G`, or `GG`) to match the size label.

## Step 4: Verify & Report

- Confirm `gh issue create` exited with code `0` and returned a valid `https://github.com/.../issues/<n>` URL.
- Reply concisely with the clickable issue URL, title, target repository, and applied label.
