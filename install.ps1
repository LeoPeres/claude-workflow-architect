# Claude Workflow Architect — Windows Installer (PowerShell)
# Installs the /workflow slash command for Claude Code

$ErrorActionPreference = "Stop"

$CommandsDir = "$env:USERPROFILE\.claude\commands"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# Check if workflow.md exists locally (cloned repo) or needs download
$LocalSource = Join-Path $ScriptDir "commands\workflow.md"

if (Test-Path $LocalSource) {
    $Source = $LocalSource
} else {
    # Download from GitHub
    $TempFile = Join-Path $env:TEMP "workflow.md"
    Write-Host "Downloading workflow.md..."
    Invoke-WebRequest -Uri "https://raw.githubusercontent.com/LeoPeres/claude-workflow-architect/main/commands/workflow.md" `
        -OutFile $TempFile
    $Source = $TempFile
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
