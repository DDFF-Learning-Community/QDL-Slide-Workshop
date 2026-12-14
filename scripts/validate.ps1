$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest
Set-Location (Split-Path $PSScriptRoot -Parent)

$root = "learning-ppt-local"
$market = Get-Content "$root/.agents/plugins/marketplace.json" -Raw | ConvertFrom-Json
$plugin = $market.plugins | Where-Object name -eq "learning-ppt-workshop"
$folder = Join-Path $root $plugin.source.path
$manifest = Get-Content "$folder/.codex-plugin/plugin.json" -Raw | ConvertFrom-Json
if ($manifest.name -cne $plugin.name -or $manifest.version -notmatch '^\d+\.\d+\.\d+$') {
    throw "Invalid plugin name or version"
}

$skills = Join-Path $folder $manifest.skills
foreach ($name in "ppt-knowledge-scope", "ppt-knowledge-plan", "ppt-page-workshop") {
    $skill = Get-Content "$skills/$name/SKILL.md" -Raw
    $agent = Get-Content "$skills/$name/agents/openai.yaml" -Raw
    if ($skill -notmatch "(?m)^name: +$name\s*$" -or $skill -notmatch '(?m)^description: +\S') {
        throw "Invalid skill metadata in $name"
    }
    if ($agent -notmatch '(?m)^ +default_prompt: +\S') {
        throw "Missing default prompt in $name"
    }
}

$readme = Get-Content README.md -Raw
foreach ($link in [regex]::Matches($readme, '\]\(([^)]+)\)')) {
    $target = $link.Groups[1].Value.Split("#")[0]
    if ($target -and $target -notmatch '^[a-z]+:' -and !(Test-Path -LiteralPath $target)) {
        throw "Broken README link: $target"
    }
}
Write-Output "QDL validation passed"
