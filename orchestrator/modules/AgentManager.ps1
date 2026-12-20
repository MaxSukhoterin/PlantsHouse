
# ==========================================
# FloraMind Orchestrator
# Module: AgentManager
# Version: 0.1.0
# ==========================================

# ------------------------------------------
# Get task from user
# ------------------------------------------

function Get-AgentTask {

    Write-Host ""
    Write-Host "Enter your task:" -ForegroundColor Cyan

    $Task = Read-Host "Task"

    if ([string]::IsNullOrWhiteSpace($Task)) {
        Write-Host "Task cannot be empty." -ForegroundColor Red
        return $null
    }

    return $Task
}

# ------------------------------------------
# Run Codex in read-only mode
# ------------------------------------------

function Invoke-CodexReadOnly {

    param(
        [Parameter(Mandatory)]
        [string]$ProjectRoot
    )

    $Task = Get-AgentTask

    if ([string]::IsNullOrWhiteSpace($Task)) {
        return
    }

    Write-Host ""
    Write-Host "Starting Codex..." -ForegroundColor Green
    Write-Host "Mode: READ ONLY" -ForegroundColor Yellow
    Write-Host ""

    & codex exec --cd $ProjectRoot --sandbox read-only $Task

    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "Codex finished successfully." -ForegroundColor Green
    }
    else {
        Write-Host ""
        Write-Host "Codex finished with errors." -ForegroundColor Red
        Write-Host "Exit code: $LASTEXITCODE" -ForegroundColor Gray
    }

    Write-Host ""
    Read-Host "Press Enter to continue"
}

# ------------------------------------------
# Run OpenCode in Plan mode
# ------------------------------------------

function Invoke-OpenCodePlan {

    param(
        [Parameter(Mandatory)]
        [string]$ProjectRoot
    )

    $Task = Get-AgentTask

    if ([string]::IsNullOrWhiteSpace($Task)) {
        return
    }

    Write-Host ""
    Write-Host "Starting OpenCode..." -ForegroundColor Green
    Write-Host "Mode: PLAN (no normal project-file edits)" -ForegroundColor Yellow
    Write-Host ""

    Push-Location -LiteralPath $ProjectRoot

    try {

        & opencode run --agent plan $Task

        if ($LASTEXITCODE -eq 0) {
            Write-Host ""
            Write-Host "OpenCode finished successfully." -ForegroundColor Green
        }
        else {
            Write-Host ""
            Write-Host "OpenCode finished with errors." -ForegroundColor Red
            Write-Host "Exit code: $LASTEXITCODE" -ForegroundColor Gray
        }

    }
    finally {
        Pop-Location
    }

    Write-Host ""
    Read-Host "Press Enter to continue"
}
