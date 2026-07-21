[CmdletBinding()]
param(
    [ValidateSet("Project", "Skill")]
    [string]$Mode = "Project",
    [string]$TargetRoot = (Get-Location).Path,
    [switch]$Apply,
    [switch]$Force,
    [switch]$UpdateAgents,
    [string]$SkillName,
    [string]$SkillDescription
)

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillRoot = Split-Path -Parent $scriptDir
$templateRoot = Join-Path $skillRoot "assets\initialization"

function Write-Utf8File {
    param(
        [string]$Path,
        [string]$Content
    )

    $directory = Split-Path -Parent $Path
    if (-not (Test-Path -LiteralPath $directory)) {
        New-Item -ItemType Directory -Force -Path $directory | Out-Null
    }

    $utf8 = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($Path, $Content, $utf8)
}

function Get-RelativePath {
    param(
        [string]$Root,
        [string]$Path
    )

    $relative = $Path.Substring($Root.Length).TrimStart("\", "/")
    return $relative -replace "\\", "/"
}

function Get-Template {
    param([string]$RelativePath)

    $path = Join-Path $templateRoot $RelativePath
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Initialization template is missing: $RelativePath"
    }

    return [System.IO.File]::ReadAllText($path)
}

function Render-Template {
    param(
        [string]$RelativePath,
        [hashtable]$Values
    )

    $content = Get-Template $RelativePath
    foreach ($key in $Values.Keys) {
        $content = $content.Replace("{{$key}}", [string]$Values[$key])
    }
    return $content
}

function ConvertTo-YamlScalar {
    param([string]$Value)

    $escaped = $Value.Replace("\", "\\").Replace('"', '\"').Replace("`r`n", "\n").Replace("`n", "\n")
    return '"' + $escaped + '"'
}

function ConvertTo-DisplayName {
    param([string]$Name)

    return (($Name -split "-") | ForEach-Object { $_.Substring(0, 1).ToUpperInvariant() + $_.Substring(1) }) -join " "
}

function Format-Bullets {
    param(
        [string[]]$Items,
        [string]$EmptyMessage
    )

    if ($null -eq $Items -or $Items.Count -eq 0) {
        return "- $EmptyMessage"
    }

    return (($Items | Select-Object -Unique | ForEach-Object { "- $_" }) -join "`n")
}

function Add-UniqueValue {
    param(
        [System.Collections.Generic.List[string]]$List,
        [string]$Value
    )

    if (-not [string]::IsNullOrWhiteSpace($Value) -and -not $List.Contains($Value)) {
        [void]$List.Add($Value)
    }
}

function Get-ProjectFiles {
    param([string]$Root)

    return @(
        Get-ChildItem -LiteralPath $Root -Recurse -File -Force -ErrorAction SilentlyContinue |
            Where-Object {
                $_.FullName -notmatch "\\(node_modules|vendor|\.git|dist|build|\.agent-stylebook)\\"
            }
    )
}

function Get-ProjectFacts {
    param([string]$Root)

    $files = Get-ProjectFiles $Root
    $stack = New-Object System.Collections.Generic.List[string]
    $packageRoots = New-Object System.Collections.Generic.List[string]
    $documents = New-Object System.Collections.Generic.List[string]
    $commands = New-Object System.Collections.Generic.List[string]
    $tokenSources = New-Object System.Collections.Generic.List[string]
    $uiEvidence = New-Object System.Collections.Generic.List[string]
    $unresolved = New-Object System.Collections.Generic.List[string]

    foreach ($file in $files) {
        $relative = Get-RelativePath $Root $file.FullName
        switch -Regex ($file.Name) {
            "^README(\\.md)?$" { Add-UniqueValue $documents $relative; break }
            "^AGENTS\\.md$" { Add-UniqueValue $documents $relative; break }
            "^(CONTRIBUTING|ARCHITECTURE|DESIGN|PROJECT)\\.md$" { Add-UniqueValue $documents $relative; break }
            "^pom\\.xml$" { Add-UniqueValue $stack "Java/Maven ($relative)"; break }
            "^(build|settings)\\.gradle(\\.kts)?$" { Add-UniqueValue $stack "Java/Gradle ($relative)"; break }
            "^pyproject\\.toml$" { Add-UniqueValue $stack "Python ($relative)"; break }
            "^go\\.mod$" { Add-UniqueValue $stack "Go ($relative)"; break }
            "^.+\\.sln$" { Add-UniqueValue $stack ".NET ($relative)"; break }
            "^Cargo\\.toml$" { Add-UniqueValue $stack "Rust ($relative)"; break }
        }

        if ($file.Name -match "^tailwind\\.config\\.(js|cjs|mjs|ts)$") {
            Add-UniqueValue $tokenSources "Tailwind configuration: $relative"
            Add-UniqueValue $uiEvidence "Tailwind configuration: $relative"
        }
    }

    $packageFiles = @($files | Where-Object { $_.Name -eq "package.json" })
    foreach ($packageFile in $packageFiles) {
        $relative = Get-RelativePath $Root $packageFile.FullName
        Add-UniqueValue $stack "Node.js package: $relative"
        Add-UniqueValue $packageRoots $relative

        try {
            $package = [System.IO.File]::ReadAllText($packageFile.FullName) | ConvertFrom-Json
            $manager = if (Test-Path -LiteralPath (Join-Path $packageFile.DirectoryName "pnpm-lock.yaml")) { "pnpm" } elseif (Test-Path -LiteralPath (Join-Path $packageFile.DirectoryName "yarn.lock")) { "yarn" } else { "npm" }

            if ($null -ne $package.scripts) {
                foreach ($script in $package.scripts.PSObject.Properties) {
                    Add-UniqueValue $commands "${relative}: $manager run $($script.Name)"
                }
            }

            $dependencyNames = New-Object System.Collections.Generic.List[string]
            foreach ($sectionName in @("dependencies", "devDependencies", "peerDependencies")) {
                $section = $package.$sectionName
                if ($null -ne $section) {
                    foreach ($dependency in $section.PSObject.Properties) {
                        Add-UniqueValue $dependencyNames $dependency.Name
                    }
                }
            }

            foreach ($framework in @("react", "vue", "@angular/core", "svelte", "next", "nuxt")) {
                if ($dependencyNames.Contains($framework)) {
                    Add-UniqueValue $stack "Frontend framework dependency: $framework ($relative)"
                }
            }

            foreach ($uiPackage in @("tailwindcss", "element-plus", "ant-design-vue", "antd", "@mui/material", "vuetify", "shadcn-ui", "lucide-react", "lucide-vue-next")) {
                if ($dependencyNames.Contains($uiPackage)) {
                    Add-UniqueValue $uiEvidence "UI dependency: $uiPackage ($relative)"
                    if ($uiPackage -eq "tailwindcss") {
                        Add-UniqueValue $tokenSources "Tailwind dependency: $relative"
                    }
                }
            }
        } catch {
            Add-UniqueValue $unresolved "Could not parse $relative; confirm package scripts and dependencies manually."
        }
    }

    foreach ($styleFile in @($files | Where-Object { $_.Extension -in @(".css", ".scss", ".sass", ".less") })) {
        try {
            if (Select-String -LiteralPath $styleFile.FullName -Pattern "--[A-Za-z]" -Quiet) {
                Add-UniqueValue $tokenSources "CSS custom properties: $(Get-RelativePath $Root $styleFile.FullName)"
            }
        } catch {
            # Ignore unreadable style files; initialization only records reliable evidence.
        }
    }

    if ($stack.Count -eq 0) {
        Add-UniqueValue $unresolved "No supported stack manifest was detected; confirm the language, build tool, and package roots."
    }
    if ($commands.Count -eq 0) {
        Add-UniqueValue $unresolved "No runnable validation command was inferred; add the project build, test, and lint commands."
    }
    if ($tokenSources.Count -eq 0) {
        Add-UniqueValue $unresolved "No design-token source was detected; confirm branding before adopting the fallback token baseline."
    }

    return [PSCustomObject]@{
        Stack = $stack
        PackageRoots = $packageRoots
        Documents = $documents
        Commands = $commands
        TokenSources = $tokenSources
        UiEvidence = $uiEvidence
        Unresolved = $unresolved
    }
}

function Publish-Artifact {
    param(
        [string]$Path,
        [string]$Content,
        [string]$Label,
        [switch]$ManagedUpdate
    )

    $exists = Test-Path -LiteralPath $Path
    if ($exists -and -not $Force -and -not $ManagedUpdate) {
        Write-Host "[preserve] $Label ($Path)"
        return
    }

    $action = if ($exists) { "update" } else { "create" }
    if (-not $Apply) {
        Write-Host "[preview:$action] $Label ($Path)"
        return
    }

    Write-Utf8File -Path $Path -Content $Content
    Write-Host "[$action] $Label ($Path)"
}

function Get-AgentBlock {
    return (Get-Template "project\AGENTS.md.template").Trim()
}

function Initialize-Project {
    param([string]$Root)

    $facts = Get-ProjectFacts $Root
    $projectName = Split-Path -Leaf $Root
    $generatedAt = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
    $outputRoot = Join-Path $Root ".agent-stylebook"

    $tokenStrategy = if ($facts.TokenSources.Count -gt 0) {
        "- Existing token sources were detected. Do not introduce `frontend-tokens.css` as a competing design source.`n" + (Format-Bullets -Items $facts.TokenSources -EmptyMessage "No token source detected.")
    } else {
        "- No token source was detected. `frontend-tokens.css` provides a neutral fallback baseline; confirm branding before using it in product code."
    }
    $tokenReference = if ($facts.TokenSources.Count -gt 0) {
        Format-Bullets -Items $facts.TokenSources -EmptyMessage "No token source detected."
    } else {
        "- `frontend-tokens.css` contains the fallback colors, typography, spacing, radii, and breakpoints."
    }
    $values = @{
        PROJECT_NAME = $projectName
        GENERATED_AT = $generatedAt
        TECH_STACK = Format-Bullets -Items $facts.Stack -EmptyMessage "No supported stack manifest detected."
        PACKAGE_ROOTS = Format-Bullets -Items $facts.PackageRoots -EmptyMessage "No package manifest detected."
        EXISTING_DOCS = Format-Bullets -Items $facts.Documents -EmptyMessage "No standard project guidance document detected."
        UNRESOLVED_FACTS = Format-Bullets -Items $facts.Unresolved -EmptyMessage "No unresolved facts detected."
        DESIGN_SYSTEM = Format-Bullets -Items $facts.TokenSources -EmptyMessage "No existing design-token source detected."
        UI_EVIDENCE = Format-Bullets -Items $facts.UiEvidence -EmptyMessage "No recognized UI dependency detected."
        TOKEN_STRATEGY = $tokenStrategy
        TOKEN_REFERENCE = $tokenReference
        COMMANDS = Format-Bullets -Items $facts.Commands -EmptyMessage "No runnable command inferred."
    }

    $projectTemplates = [ordered]@{
        "README.md" = "project\README.md.template"
        "PROJECT.md" = "project\PROJECT.md.template"
        "FRONTEND.md" = "project\FRONTEND.md.template"
        "WORKFLOW.md" = "project\WORKFLOW.md.template"
    }
    foreach ($artifact in $projectTemplates.GetEnumerator()) {
        Publish-Artifact -Path (Join-Path $outputRoot $artifact.Key) -Content (Render-Template -RelativePath $artifact.Value -Values $values) -Label ".agent-stylebook/$($artifact.Key)"
    }
    if ($facts.TokenSources.Count -eq 0) {
        Publish-Artifact -Path (Join-Path $outputRoot "frontend-tokens.css") -Content (Get-Template "project\frontend-tokens.css.template") -Label ".agent-stylebook/frontend-tokens.css"
    }

    $agentsPath = Join-Path $Root "AGENTS.md"
    if (-not (Test-Path -LiteralPath $agentsPath)) {
        Publish-Artifact -Path $agentsPath -Content (Get-AgentBlock) -Label "AGENTS.md"
    } elseif ($UpdateAgents) {
        $block = Get-AgentBlock
        $existing = [System.IO.File]::ReadAllText($agentsPath)
        $pattern = "(?s)<!-- agent-stylebook:init:start -->.*?<!-- agent-stylebook:init:end -->"
        $content = if ([regex]::IsMatch($existing, $pattern)) {
            [regex]::Replace($existing, $pattern, $block)
        } else {
            $existing.TrimEnd() + "`n`n" + $block + "`n"
        }
        Publish-Artifact -Path $agentsPath -Content $content -Label "managed Agent Stylebook block in AGENTS.md" -ManagedUpdate
    } else {
        Write-Host "[preserve] Existing AGENTS.md is unchanged. Use -UpdateAgents to append or refresh the managed block."
    }

    Write-Host "Project initialization completed in $(if ($Apply) { 'apply' } else { 'preview' }) mode."
}

function Initialize-Skill {
    param([string]$Root)

    if ($UpdateAgents) {
        throw "-UpdateAgents is only valid in Project mode."
    }
    if ([string]::IsNullOrWhiteSpace($SkillName) -or [string]::IsNullOrWhiteSpace($SkillDescription)) {
        throw "Skill mode requires -SkillName and -SkillDescription."
    }
    if ($SkillName.Length -gt 63 -or $SkillName -notmatch "^[a-z0-9]+(?:-[a-z0-9]+)*$") {
        throw "-SkillName must contain lowercase letters, digits, and single hyphens only, with a maximum length of 63."
    }

    $skillPath = Join-Path $Root $SkillName
    $displayName = ConvertTo-DisplayName $SkillName
    $values = @{
        SKILL_NAME = $SkillName
        SKILL_DISPLAY_NAME = $displayName
        SKILL_DESCRIPTION = ConvertTo-YamlScalar $SkillDescription
        SKILL_DISPLAY_NAME_YAML = ConvertTo-YamlScalar $displayName
        SKILL_SHORT_DESCRIPTION = ConvertTo-YamlScalar "Workflow for $displayName."
        SKILL_DEFAULT_PROMPT = ConvertTo-YamlScalar ("Use `$$SkillName to " + $SkillDescription)
    }

    $skillTemplates = [ordered]@{
        "SKILL.md" = "skill\SKILL.md.template"
        "agents\openai.yaml" = "skill\openai.yaml.template"
        "references\workflow.md" = "skill\workflow.md.template"
        "references\frontend.md" = "skill\frontend.md.template"
        "assets\frontend-tokens.css" = "skill\frontend-tokens.css.template"
    }
    foreach ($artifact in $skillTemplates.GetEnumerator()) {
        Publish-Artifact -Path (Join-Path $skillPath $artifact.Key) -Content (Render-Template -RelativePath $artifact.Value -Values $values) -Label "$SkillName/$($artifact.Key)"
    }

    Write-Host "Skill initialization completed in $(if ($Apply) { 'apply' } else { 'preview' }) mode."
}

if (-not (Test-Path -LiteralPath $TargetRoot -PathType Container)) {
    throw "Target root does not exist or is not a directory: $TargetRoot"
}

$resolvedTargetRoot = (Resolve-Path -LiteralPath $TargetRoot).Path
if ($Mode -eq "Project") {
    Initialize-Project $resolvedTargetRoot
} else {
    Initialize-Skill $resolvedTargetRoot
}
