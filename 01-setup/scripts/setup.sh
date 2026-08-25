#!/usr/bin/env bash
set -euo pipefail

echo "=== AI Learning - Setup ==="

# uv
if ! command -v uv &> /dev/null; then
    echo "[1/4] Instalando uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
else
    echo "[1/4] uv ja instalado: $(uv --version)"
fi

# Python
echo "[2/4] Instalando Python 3.12..."
uv python install 3.12

# Virtualenv
echo "[3/4] Criando virtualenv..."
uv venv --python 3.12
source .venv/bin/activate

# Dependencias
echo "[4/4] Instalando dependencias..."
uv pip install -e ".[dev]"

# PyTorch (auto-detect GPU)
echo ""
echo "Detectando GPU..."
if command -v nvidia-smi &> /dev/null; then
    echo "NVIDIA detectada. Instalando PyTorch com CUDA..."
    uv pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu124
elif lspci 2>/dev/null | grep -qi amd; then
    echo "AMD detectada. Instalando PyTorch com ROCm..."
    uv pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/rocm6.1
else
    echo "GPU nao detectada. Instalando PyTorch CPU..."
    uv pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
fi

echo ""
echo "=== Setup completo ==="
echo "Ative o ambiente: source .venv/bin/activate"
echo "Verifique: python scripts/verify.py"
