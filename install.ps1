# Claude Workflow Architect — Windows Installer (PowerShell)
# Installs the /workflow slash command for Claude Code

$ErrorActionPreference = "Stop"

$CommandsDir = "$env:USERPROFILE\.claude\commands"

# Detect if running from local clone or remote (irm | iex)
$LocalSource = $null
if ($MyInvocation.MyCommand.Path) {
    $ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    $Candidate = Join-Path $ScriptDir "commands\workflow.md"
    if (Test-Path $Candidate) {
        $LocalSource = $Candidate
    }
}

if ($LocalSource) {
    $Source = $LocalSource
    Write-Host "Installing from local clone..."
} else {
    # Download from GitHub
    $Source = Join-Path $env:TEMP "workflow.md"
    Write-Host "Downloading workflow.md..."
    Invoke-WebRequest -Uri "https://raw.githubusercontent.com/LeoPeres/claude-workflow-architect/main/commands/workflow.md" `
        -OutFile $Source -UseBasicParsing
}

# Create directory and copy
if (-not (Test-Path $CommandsDir)) {
    New-Item -ItemType Directory -Path $CommandsDir -Force | Out-Null
}

Copy-Item $Source -Destination (Join-Path $CommandsDir "workflow.md") -Force

Write-Host ""
Write-Host "  Workflow Architect installed!" -ForegroundColor Green
Write-Host ""
Write-Host "  Usage: open Claude Code in any project and type:"
Write-Host "    /workflow              - analyze project and show available workflows"
Write-Host "    /workflow qa           - generate QA workflow"
Write-Host "    /workflow performance  - generate Performance workflow"
Write-Host "    /workflow security-hardening - generate Security workflow"
Write-Host ""
Write-Host "  Installed to: $CommandsDir\workflow.md"
Write-Host ""
