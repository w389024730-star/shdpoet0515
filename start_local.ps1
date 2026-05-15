$ErrorActionPreference = "Stop"

$projectDir = $PSScriptRoot
$venvDir = Join-Path $projectDir ".venv"
$venvPython = Join-Path $venvDir "Scripts\python.exe"
$requirementsFile = Join-Path $projectDir "requirements.txt"
$secretScript = Join-Path $projectDir "start_local.secret.ps1"

function Resolve-SystemPython {
    $pythonCommand = Get-Command python.exe -ErrorAction SilentlyContinue
    if ($pythonCommand) {
        return @($pythonCommand.Source)
    }

    $pyLauncher = Get-Command py.exe -ErrorAction SilentlyContinue
    if ($pyLauncher) {
        return @($pyLauncher.Source, "-3")
    }

    throw "Python 3 was not found. Please install Python 3.12+ and reopen this script."
}

function Invoke-Python {
    param(
        [Parameter(Mandatory = $true)]
        [string[]]$Command,
        [Parameter(Mandatory = $true)]
        [string[]]$Arguments
    )

    $executable = $Command[0]
    $commandArgs = @()
    if ($Command.Length -gt 1) {
        $commandArgs += $Command[1..($Command.Length - 1)]
    }
    $commandArgs += $Arguments
    & $executable @commandArgs
}

function Ensure-LocalEnvironment {
    $needsBootstrap = -not (Test-Path $venvPython)
    if (-not $needsBootstrap) {
        & $venvPython -c "import fastapi, uvicorn, playwright" *> $null
        $needsBootstrap = $LASTEXITCODE -ne 0
    }

    if (-not $needsBootstrap) {
        return
    }

    $pythonCommand = Resolve-SystemPython

    if (-not (Test-Path $venvPython)) {
        Write-Host "Creating local virtual environment..." -ForegroundColor Cyan
        Invoke-Python -Command $pythonCommand -Arguments @("-m", "venv", $venvDir)
    }

    Write-Host "Installing project dependencies..." -ForegroundColor Cyan
    & $venvPython -m pip install --upgrade pip setuptools wheel
    & $venvPython -m pip install -r $requirementsFile

    Write-Host "Installing Playwright Chromium..." -ForegroundColor Cyan
    & $venvPython -m playwright install chromium
}

Set-Location $projectDir

if (Test-Path $secretScript) {
    . $secretScript
}

Ensure-LocalEnvironment

if (-not $env:PYTHONPATH) {
    $env:PYTHONPATH = "$projectDir;$venvDir\Lib\site-packages"
}

& $venvPython -m uvicorn app.main:app --port 8000 --host 127.0.0.1
