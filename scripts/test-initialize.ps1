param()

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$initializer = Join-Path $scriptDir "initialize.ps1"
$testRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("agent-stylebook-init-" + [System.Guid]::NewGuid().ToString("N"))

function Assert-True {
    param(
        [bool]$Condition,
        [string]$Message
    )

    if (-not $Condition) {
        throw "Assertion failed: $Message"
    }
}

function Write-Utf8File {
    param(
        [string]$Path,
        [string]$Content
    )

    $directory = Split-Path -Parent $Path
    New-Item -ItemType Directory -Force -Path $directory | Out-Null
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($Path, $Content, $utf8)
}

try {
    New-Item -ItemType Directory -Force -Path $testRoot | Out-Null

    $emptyProject = Join-Path $testRoot "empty-project"
    New-Item -ItemType Directory -Force -Path $emptyProject | Out-Null
    & $initializer -Mode Project -TargetRoot $emptyProject | Out-Null
    Assert-True (-not (Test-Path -LiteralPath (Join-Path $emptyProject ".agent-stylebook"))) "preview must not create project documents"
    Assert-True (-not (Test-Path -LiteralPath (Join-Path $emptyProject "AGENTS.md"))) "preview must not create AGENTS.md"

    & $initializer -Mode Project -TargetRoot $emptyProject -Apply | Out-Null
    foreach ($relative in @(".agent-stylebook\README.md", ".agent-stylebook\PROJECT.md", ".agent-stylebook\FRONTEND.md", ".agent-stylebook\WORKFLOW.md", ".agent-stylebook\frontend-tokens.css", "AGENTS.md")) {
        Assert-True (Test-Path -LiteralPath (Join-Path $emptyProject $relative)) "project initialization must create $relative"
    }
    $createdAgents = [System.IO.File]::ReadAllText((Join-Path $emptyProject "AGENTS.md"))
    Assert-True ([regex]::Matches($createdAgents, "agent-stylebook:init:start").Count -eq 1) "new AGENTS.md must use one managed block"
    & $initializer -Mode Project -TargetRoot $emptyProject -Apply -UpdateAgents | Out-Null
    $updatedCreatedAgents = [System.IO.File]::ReadAllText((Join-Path $emptyProject "AGENTS.md"))
    Assert-True ([regex]::Matches($updatedCreatedAgents, "agent-stylebook:init:start").Count -eq 1) "managed block in new AGENTS.md must remain idempotent"

    $projectContext = Join-Path $emptyProject ".agent-stylebook\PROJECT.md"
    Write-Utf8File -Path $projectContext -Content "sentinel"
    & $initializer -Mode Project -TargetRoot $emptyProject -Apply | Out-Null
    Assert-True ([System.IO.File]::ReadAllText($projectContext) -eq "sentinel") "existing generated document must remain unchanged without -Force"
    & $initializer -Mode Project -TargetRoot $emptyProject -Apply -Force | Out-Null
    Assert-True ([System.IO.File]::ReadAllText($projectContext) -ne "sentinel") "-Force must replace generated document"

    $existingProject = Join-Path $testRoot "existing-project"
    New-Item -ItemType Directory -Force -Path (Join-Path $existingProject "src") | Out-Null
    Write-Utf8File -Path (Join-Path $existingProject "AGENTS.md") -Content "# Existing Guidance"
    Write-Utf8File -Path (Join-Path $existingProject "package.json") -Content '{"scripts":{"test":"node test.js"},"dependencies":{"tailwindcss":"1.0.0","react":"1.0.0"}}'
    Write-Utf8File -Path (Join-Path $existingProject "src\theme.css") -Content ':root { --brand: #123456; }'
    & $initializer -Mode Project -TargetRoot $existingProject -Apply | Out-Null
    Assert-True ([System.IO.File]::ReadAllText((Join-Path $existingProject "AGENTS.md")) -eq "# Existing Guidance") "existing AGENTS.md must remain unchanged"
    Assert-True (-not (Test-Path -LiteralPath (Join-Path $existingProject ".agent-stylebook\frontend-tokens.css"))) "existing token source must prevent fallback token file"
    & $initializer -Mode Project -TargetRoot $existingProject -Apply -UpdateAgents | Out-Null
    $agentsContent = [System.IO.File]::ReadAllText((Join-Path $existingProject "AGENTS.md"))
    Assert-True ($agentsContent.Contains("agent-stylebook:init:start")) "-UpdateAgents must append managed block"
    & $initializer -Mode Project -TargetRoot $existingProject -Apply -UpdateAgents | Out-Null
    $markerCount = [regex]::Matches([System.IO.File]::ReadAllText((Join-Path $existingProject "AGENTS.md")), "agent-stylebook:init:start").Count
    Assert-True ($markerCount -eq 1) "managed block must be idempotent"

    $skillParent = Join-Path $testRoot "skills"
    New-Item -ItemType Directory -Force -Path $skillParent | Out-Null
    & $initializer -Mode Skill -TargetRoot $skillParent -SkillName "demo-skill" -SkillDescription "Use when Codex needs demo workflow guidance." | Out-Null
    Assert-True (-not (Test-Path -LiteralPath (Join-Path $skillParent "demo-skill"))) "skill preview must not create a directory"
    & $initializer -Mode Skill -TargetRoot $skillParent -SkillName "demo-skill" -SkillDescription "Use when Codex needs demo workflow guidance." -Apply | Out-Null
    foreach ($relative in @("SKILL.md", "agents\openai.yaml", "references\workflow.md", "references\frontend.md", "assets\frontend-tokens.css")) {
        Assert-True (Test-Path -LiteralPath (Join-Path $skillParent "demo-skill\$relative")) "skill initialization must create $relative"
    }
    $generatedSkill = [System.IO.File]::ReadAllText((Join-Path $skillParent "demo-skill\SKILL.md"))
    $generatedMetadata = [System.IO.File]::ReadAllText((Join-Path $skillParent "demo-skill\agents\openai.yaml"))
    Assert-True ($generatedSkill.Contains("name: demo-skill")) "skill frontmatter must use requested name"
    Assert-True ($generatedSkill.Contains('description: "Use when Codex needs demo workflow guidance."')) "skill frontmatter must use requested description"
    Assert-True ($generatedMetadata.Contains('allow_implicit_invocation: true')) "skill metadata must allow implicit invocation"
    Assert-True ($generatedMetadata.Contains('default_prompt: "Use $demo-skill')) "skill metadata must reference the generated skill"

    $invalidNameFailed = $false
    try {
        & $initializer -Mode Skill -TargetRoot $skillParent -SkillName "Invalid Skill" -SkillDescription "Use when invalid." -Apply | Out-Null
    } catch {
        $invalidNameFailed = $true
    }
    Assert-True $invalidNameFailed "invalid skill names must fail"

    Write-Host "Initialization fixture tests passed."
} finally {
    if (Test-Path -LiteralPath $testRoot) {
        Remove-Item -LiteralPath $testRoot -Recurse -Force
    }
}
