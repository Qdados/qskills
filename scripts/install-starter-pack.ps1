$ErrorActionPreference = "Stop"

$ownSkills = @(
    @("https://github.com/Qdados/qskills", "qissue")
)

$externalSkills = @(
    @("https://github.com/obra/superpowers", "brainstorming"),
    @("https://github.com/vercel-labs/skills", "find-skills"),
    @("https://uizze.sh/", "")
)

Write-Host "=== Instalando skills proprias da Qdados ==="
foreach ($entry in $ownSkills) {
    Write-Host "[..] $($entry[1]) ($($entry[0]))"
    npx skills add $entry[0] --skill $entry[1]
}

Write-Host "`n=== Instalando skills externas ==="
foreach ($entry in $externalSkills) {
    if ($entry[1]) {
        Write-Host "[..] $($entry[1]) ($($entry[0]))"
        npx skills add $entry[0] --skill $entry[1]
    } else {
        Write-Host "[..] $($entry[0])"
        npx skills add $entry[0]
    }
}

Write-Host "`nStarter pack instalado! Rode /skills reload no Antigravity CLI ou abra uma nova conversa."
