
# ==========================================
# FloraMind Orchestrator
# Version: 0.1.0
# Description: Central agent management
# ==========================================

$ErrorActionPreference = "Continue"

# Root directory of the project
$ProjectRoot = Split-Path -Parent $PSScriptRoot
. (Join-Path $PSScriptRoot "modules\AgentManager.ps1")
# ------------------------------------------
# Display application header
# ------------------------------------------

function Show-Header {
    Clear-Host

    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host "       FLORAMIND ORCHESTRATOR" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host "       AI AGENT MANAGEMENT SYSTEM"
    Write-Host ""
    Write-Host "Project: $ProjectRoot" -ForegroundColor DarkGray
    Write-Host ""
}

# ------------------------------------------
# Check installed tools
# ------------------------------------------

function Test-Agents {

    Write-Host ""
    Write-Host "Checking development tools..." -ForegroundColor Cyan
    Write-Host ""

    $Tools = @(
        "codex",
        "opencode",
        "openspec",
        "git"
    )

    foreach ($Tool in $Tools) {

        $Command = Get-Command $Tool -ErrorAction SilentlyContinue

        if ($null -eq $Command) {
            Write-Host "[NOT FOUND] $Tool" -ForegroundColor Red
            continue
        }

        $Version = & $Tool --version 2>&1 |
            Select-Object -First 1

        Write-Host "[AVAILABLE] $Tool" -ForegroundColor Green
        Write-Host "            $Version" -ForegroundColor Gray
    }

    Write-Host ""
    Read-Host "Press Enter to continue"
}

# ------------------------------------------
# Display Git status
# ------------------------------------------

function Show-GitStatus {

    Write-Host ""
    Write-Host "Checking Git status..." -ForegroundColor Cyan
    Write-Host ""

    Push-Location $ProjectRoot

    try {

        if (Test-Path (Join-Path $ProjectRoot ".git")) {

            git status --short --branch

        } else {

            Write-Host "Git repository not initialized." -ForegroundColor Yellow
        }

    }
    finally {
        Pop-Location
    }

    Write-Host ""
    Read-Host "Press Enter to continue"
}

# ------------------------------------------
# Main menu
# ------------------------------------------

do {

    Show-Header

    Write-Host "MAIN MENU" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "[1] Check development tools"
    Write-Host "[2] Check Git status"
    Write-Host "[3] Run Codex (Read-only)"
    Write-Host "[4] Run OpenCode (Plan mode)"
    Write-Host "[0] Exit"
    Write-Host ""

    $Choice = Read-Host "Select an option"

    switch ($Choice) {

        "1" {
            Test-Agents
        }

        "2" {
            Show-GitStatus
        }
        "3" {
            Invoke-CodexReadOnly -ProjectRoot $ProjectRoot
        }

        "4" {
            Invoke-OpenCodePlan -ProjectRoot $ProjectRoot
        }

        "0" {
            Write-Host ""
            Write-Host "FloraMind Orchestrator stopped." -ForegroundColor Yellow
        }

        default {
            Write-Host "Invalid option!" -ForegroundColor Red
            Start-Sleep -Seconds 1
        }
    }

} while ($Choice -ne "0")
