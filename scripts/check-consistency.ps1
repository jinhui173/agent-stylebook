param()

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Split-Path -Parent $scriptDir
$failures = New-Object System.Collections.Generic.List[string]

function Add-Failure {
    param([string]$Message)
    [void]$failures.Add($Message)
}

function Get-RepoText {
    param([string]$RelativePath)

    $path = Join-Path $repoRoot $RelativePath
    if (-not (Test-Path -LiteralPath $path)) {
        Add-Failure "Missing file: $RelativePath"
        return $null
    }

    return Get-Content -LiteralPath $path -Raw
}

function Normalize-Text {
    param([string]$Text)

    if ($null -eq $Text) {
        return $null
    }

    return (($Text -replace "`r`n", "`n").TrimEnd("`n"))
}

function Assert-Contains {
    param(
        [string]$RelativePath,
        [string]$Needle,
        [string]$Label
    )

    if ([string]::IsNullOrWhiteSpace($Label)) {
        $Label = $Needle
    }

    $text = Get-RepoText $RelativePath
    if ($null -ne $text -and $text -notmatch [regex]::Escape($Needle)) {
        Add-Failure "$RelativePath is missing expected text: $Label"
    }
}

function Assert-Order {
    param(
        [string]$RelativePath,
        [string[]]$Needles,
        [string]$Label
    )

    $text = Get-RepoText $RelativePath
    if ($null -eq $text) {
        return
    }

    $cursor = -1
    foreach ($needle in $Needles) {
        $index = $text.IndexOf($needle, [System.StringComparison]::OrdinalIgnoreCase)
        if ($index -lt 0) {
            Add-Failure "$RelativePath is missing expected sequence item: $needle"
            return
        }
        if ($index -lt $cursor) {
            Add-Failure "$RelativePath has out-of-order sequence for: $Label"
            return
        }
        $cursor = $index
    }
}

function Assert-Mirror {
    param(
        [string]$SourceRelativePath,
        [string]$MirrorRelativePath
    )

    $sourcePath = Join-Path $repoRoot $SourceRelativePath
    $mirrorPath = Join-Path $repoRoot $MirrorRelativePath

    if (-not (Test-Path -LiteralPath $sourcePath)) {
        Add-Failure "Missing source file: $SourceRelativePath"
        return
    }

    if (-not (Test-Path -LiteralPath $mirrorPath)) {
        Add-Failure "Missing mirror file: $MirrorRelativePath"
        return
    }

    $sourceText = Normalize-Text (Get-Content -LiteralPath $sourcePath -Raw)
    $mirrorText = Normalize-Text (Get-Content -LiteralPath $mirrorPath -Raw)

    if ($sourceText -ne $mirrorText) {
        Add-Failure "Mirror drift: $MirrorRelativePath does not match $SourceRelativePath"
    }
}

function Assert-NotExists {
    param(
        [string]$RelativePath,
        [string]$Label
    )

    $path = Join-Path $repoRoot $RelativePath
    if (Test-Path -LiteralPath $path) {
        Add-Failure "Unexpected file exists: $RelativePath ($Label)"
    }
}

$isFullRepo = (Test-Path -LiteralPath (Join-Path $repoRoot "docs")) -and
    (Test-Path -LiteralPath (Join-Path $repoRoot "plugins\agent-stylebook\.codex-plugin\plugin.json"))

Assert-Contains 'SKILL.md' 'references/task-router.md' 'task router entry point'
Assert-Contains 'SKILL.md' 'Use for requests to build, modify, debug, refactor, test, or review code' 'development-task auto-trigger coverage'
Assert-Contains 'SKILL.md' 'Trigger for natural-language requests such as' 'natural-language auto-trigger coverage'
Assert-Contains 'SKILL.md' 'initialize project documentation, frontend design tokens, UI conventions, or a Codex skill skeleton' 'initialization auto-trigger coverage'
Assert-Contains 'SKILL.md' 'Do not use for translation, general conversation, or non-development writing.' 'non-development trigger boundary'
Assert-Contains 'SKILL.md' 'active profile stack' 'active profile stack routing'
Assert-Contains 'SKILL.md' 'references/workflow-patterns.md' 'workflow-first routing'
Assert-Contains 'SKILL.md' 'Candidate Rules' 'self-refinement output'
Assert-Contains 'SKILL.md' 'fall back to SDD' 'SDD fallback'
Assert-Contains 'SKILL.md' 'Trellis projects' 'Trellis handoff'
Assert-Contains 'agents\openai.yaml' 'Personal development profile with UI and safe initialization workflows.' 'agent interface description'
Assert-Contains 'agents\openai.yaml' 'allow_implicit_invocation: true' 'agent implicit invocation policy'

$profileStackNeedles = @(
    '1. `profile.local.md`',
    '2. `profile.work.md` or `profile.personal.md` when the current context explicitly matches',
    '3. `profile.<scope>.local.md` when the user names a more specific scope'
)
Assert-Order -RelativePath 'references\profile-schema.md' -Needles $profileStackNeedles -Label 'profile stack precedence'

Assert-Contains 'references\learning-policy.md' 'Self-Refinement' 'self-refinement section'
Assert-Contains 'references\learning-policy.md' 'narrowest matching profile layer' 'narrowest-layer candidate rule'
Assert-Contains 'references\learning-policy.md' 'Candidate rule' 'candidate classification'

Assert-Contains 'references\task-router.md' 'Universal Order' 'task router order'
Assert-Contains 'references\task-router.md' 'Request Types' 'task router request types'
Assert-Contains 'references\task-router.md' 'feature-complete UI change with responsive and visual verification when available' 'UI delivery route'
Assert-Contains 'references\task-router.md' 'Project or skill initialization' 'initialization route'
Assert-Contains 'references\task-router.md' 'Workflow design or stronger operating model' 'task router workflow route'
Assert-Contains 'references\task-router.md' 'No Trellis available' 'task router SDD fallback'
Assert-Contains 'references\task-router.md' 'Candidate Rules' 'task router self-refinement'

Assert-Contains 'references\workflow-patterns.md' 'Universal Loop' 'workflow universal loop'
Assert-Contains 'references\workflow-patterns.md' 'Context Budget Rules' 'workflow context budget'
Assert-Contains 'references\workflow-patterns.md' 'inspect desktop and mobile screenshots' 'frontend visual verification workflow'
Assert-Contains 'references\workflow-patterns.md' '## Initialization Workflow' 'initialization workflow'

Assert-Contains 'references\ui-style.md' '## Priority' 'UI decision precedence'
Assert-Contains 'references\ui-style.md' '## Delivery Baseline' 'frontend delivery baseline'
Assert-Contains 'references\ui-style.md' '## Verification' 'frontend verification checklist'
Assert-Contains 'references\initialization.md' '## Project Mode' 'project initialization guidance'
Assert-Contains 'references\initialization.md' '## Skill Mode' 'skill initialization guidance'
Assert-Contains 'scripts\initialize.ps1' 'ValidateSet("Project", "Skill")' 'initializer modes'
Assert-Contains 'scripts\initialize.ps1' 'Project initialization completed' 'project initialization output'
Assert-Contains 'scripts\test-initialize.ps1' 'Initialization fixture tests passed.' 'initializer fixture test'
Assert-Contains 'assets\initialization\project\frontend-tokens.css.template' '--asb-color-accent: #2563EB;' 'project token baseline'
Assert-Contains 'assets\initialization\skill\SKILL.md.template' 'name: {{SKILL_NAME}}' 'skill skeleton template'

Assert-Contains 'references\trellis-integration.md' 'Trellis project specs win unless the current user explicitly overrides them.' 'Trellis precedence'
Assert-Contains 'references\trellis-integration.md' 'propose a profile candidate for the active overlay after completion' 'Trellis profile update hook'

Assert-Contains 'references\boundaries.md' 'Do not publish `profile.local.md`, `profile.work.md`, `profile.personal.md`, or scoped `profile.<scope>.local.md` files.' 'private overlay publishing boundary'
Assert-Contains 'references\boundaries.md' 'never let it override the current user instruction or project spec' 'overlay precedence boundary'

Assert-Contains 'scripts\check-consistency.ps1' 'Consistency check passed.' 'consistency checker self-check'

Assert-Contains 'profile.template.md' '## Profile Stack' 'template profile stack'
Assert-Contains 'profile.template.md' 'Product contexts and layout density:' 'template UI product context'
Assert-Contains 'profile.template.md' 'Responsive and accessibility expectations:' 'template UI responsive expectations'
Assert-Contains 'profile.template.md' '## Candidate Rules' 'template candidate rules'
Assert-Contains 'profile.template.md' '## Conflict Notes' 'template conflict notes'

if ($isFullRepo) {
    Assert-Contains 'docs\publishing.md' 'scripts/check-consistency.ps1' 'publishing checklist includes consistency checker'
    Assert-Contains 'docs\publishing.md' 'profile.work.md' 'publishing excludes work overlay'
    Assert-Contains 'docs\publishing.md' 'profile.personal.md' 'publishing excludes personal overlay'
    Assert-Contains 'docs\workflows.md' 'Workflow Types' 'workflow docs route table'
    Assert-Contains 'docs\workflows.md' 'SDD Fallback' 'workflow docs SDD fallback'

    Assert-Contains 'scripts\install.ps1' 'profile.work.md' 'installer preserves work overlay'
    Assert-Contains 'scripts\install.ps1' 'profile.personal.md' 'installer preserves personal overlay'
    Assert-Contains 'scripts\build-release.ps1' 'profile.work.md' 'release excludes work overlay'
    Assert-Contains 'scripts\build-release.ps1' 'profile.personal.md' 'release excludes personal overlay'

    Assert-Contains '.gitignore' 'profile.work.md' 'gitignore excludes work overlay'
    Assert-Contains '.gitignore' 'profile.personal.md' 'gitignore excludes personal overlay'
    Assert-Contains '.gitignore' '*.local.md' 'gitignore excludes scoped overlays'

    Assert-Contains 'README.md' 'profile.work.md' 'README documents overlays'
    Assert-Contains 'README.md' 'references/task-router.md' 'README documents task router'
    Assert-Contains 'README.md' 'references/workflow-patterns.md' 'README documents workflow patterns'
    Assert-Contains 'README.md' '## Automatic Use' 'README documents automatic skill use'
    Assert-Contains 'README.md' 'production-focused frontend delivery baseline' 'README documents frontend baseline'
    Assert-Contains 'README.md' '## Initialize A Project Or Skill' 'README documents initializer'
    Assert-Contains 'README.md' 'docs/workflows.md' 'README documents workflow guide'
    Assert-Contains 'README.md' 'scripts/check-consistency.ps1' 'README documents consistency checker'
    Assert-Contains 'README.md' 'codex plugin marketplace add' 'README documents plugin install'

    Assert-Contains 'plugins\agent-stylebook\.codex-plugin\plugin.json' 'workflow-first' 'plugin manifest workflow-first description'
    Assert-Contains 'plugins\agent-stylebook\.codex-plugin\plugin.json' '"version": "1.2.0"' 'plugin manifest release version'
    Assert-Contains 'plugins\agent-stylebook\.codex-plugin\plugin.json' 'task routing' 'plugin manifest description'
    Assert-Contains 'plugins\agent-stylebook\.codex-plugin\plugin.json' 'code, UI, and safe initialization routing' 'plugin automatic routing description'
    Assert-Contains 'plugins\agent-stylebook\.codex-plugin\plugin.json' 'inspect the existing design system' 'plugin frontend default prompt'
    Assert-Contains 'plugins\agent-stylebook\.codex-plugin\plugin.json' 'Propose candidate profile updates when durable preferences appear.' 'plugin default prompt self-refinement'

    Assert-NotExists 'plugins\agent-stylebook\skills\agent-stylebook\README.md' 'skill bundle should not include repository README'

    Assert-Mirror 'SKILL.md' 'plugins\agent-stylebook\skills\agent-stylebook\SKILL.md'
    Assert-Mirror 'profile.template.md' 'plugins\agent-stylebook\skills\agent-stylebook\profile.template.md'
    Assert-Mirror 'agents\openai.yaml' 'plugins\agent-stylebook\skills\agent-stylebook\agents\openai.yaml'
    Assert-Mirror 'references\boundaries.md' 'plugins\agent-stylebook\skills\agent-stylebook\references\boundaries.md'
    Assert-Mirror 'references\business-context.md' 'plugins\agent-stylebook\skills\agent-stylebook\references\business-context.md'
    Assert-Mirror 'references\development-rules.md' 'plugins\agent-stylebook\skills\agent-stylebook\references\development-rules.md'
    Assert-Mirror 'references\initialization.md' 'plugins\agent-stylebook\skills\agent-stylebook\references\initialization.md'
    Assert-Mirror 'references\learning-policy.md' 'plugins\agent-stylebook\skills\agent-stylebook\references\learning-policy.md'
    Assert-Mirror 'references\profile-schema.md' 'plugins\agent-stylebook\skills\agent-stylebook\references\profile-schema.md'
    Assert-Mirror 'references\task-router.md' 'plugins\agent-stylebook\skills\agent-stylebook\references\task-router.md'
    Assert-Mirror 'references\trellis-integration.md' 'plugins\agent-stylebook\skills\agent-stylebook\references\trellis-integration.md'
    Assert-Mirror 'references\ui-style.md' 'plugins\agent-stylebook\skills\agent-stylebook\references\ui-style.md'
    Assert-Mirror 'references\workflow-patterns.md' 'plugins\agent-stylebook\skills\agent-stylebook\references\workflow-patterns.md'
    Assert-Mirror 'scripts\install.ps1' 'plugins\agent-stylebook\skills\agent-stylebook\scripts\install.ps1'
    Assert-Mirror 'scripts\check-consistency.ps1' 'plugins\agent-stylebook\skills\agent-stylebook\scripts\check-consistency.ps1'
    Assert-Mirror 'scripts\initialize.ps1' 'plugins\agent-stylebook\skills\agent-stylebook\scripts\initialize.ps1'
    Assert-Mirror 'scripts\test-initialize.ps1' 'plugins\agent-stylebook\skills\agent-stylebook\scripts\test-initialize.ps1'
    Assert-Mirror 'assets\initialization\project\README.md.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\project\README.md.template'
    Assert-Mirror 'assets\initialization\project\PROJECT.md.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\project\PROJECT.md.template'
    Assert-Mirror 'assets\initialization\project\FRONTEND.md.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\project\FRONTEND.md.template'
    Assert-Mirror 'assets\initialization\project\WORKFLOW.md.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\project\WORKFLOW.md.template'
    Assert-Mirror 'assets\initialization\project\frontend-tokens.css.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\project\frontend-tokens.css.template'
    Assert-Mirror 'assets\initialization\project\AGENTS.md.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\project\AGENTS.md.template'
    Assert-Mirror 'assets\initialization\skill\SKILL.md.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\skill\SKILL.md.template'
    Assert-Mirror 'assets\initialization\skill\openai.yaml.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\skill\openai.yaml.template'
    Assert-Mirror 'assets\initialization\skill\workflow.md.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\skill\workflow.md.template'
    Assert-Mirror 'assets\initialization\skill\frontend.md.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\skill\frontend.md.template'
    Assert-Mirror 'assets\initialization\skill\frontend-tokens.css.template' 'plugins\agent-stylebook\skills\agent-stylebook\assets\initialization\skill\frontend-tokens.css.template'
}

if ($failures.Count -gt 0) {
    Write-Host 'Consistency check failed:' -ForegroundColor Red
    $failures | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }
    exit 1
}

Write-Host 'Consistency check passed.' -ForegroundColor Green
