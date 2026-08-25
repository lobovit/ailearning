#Requires -Version 5.1
$ErrorActionPreference = "Stop"

Write-Host "=== AI Learning - Setup ===" -ForegroundColor Cyan

# uv
if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
    Write-Host "[1/4] Instalando uv..."
    irm https://astral.sh/uv/install.ps1 | iex
} else {
    Write-Host "[1/4] uv ja instalado: $(uv --version)"
}

# Python
Write-Host "[2/4] Instalando Python 3.12..."
uv python install 3.12

# Virtualenv
Write-Host "[3/4] Criando virtualenv..."
uv venv --python 3.12
.venv\Scripts\Activate.ps1

# Dependencias
Write-Host "[4/4] Instalando dependencias..."
uv pip install -e ".[dev]"

# PyTorch (CPU no Windows sem GPU)
Write-Host ""
Write-Host "Instalando PyTorch CPU..."
uv pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu

Write-Host ""
Write-Host "=== Setup completo ===" -ForegroundColor Green
Write-Host "Ative o ambiente: .venv\Scripts\Activate.ps1"
Write-Host "Verifique: python scripts\verify.py"
