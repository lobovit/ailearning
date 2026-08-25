"""Verificacao do ambiente de IA."""
import sys

def check_python():
    v = sys.version_info
    ok = v >= (3, 12)
    status = "OK" if ok else "ERRO"
    print(f"[{status}] Python {v.major}.{v.minor}.{v.micro} (precisa >= 3.12)")
    return ok

def check_numpy():
    try:
        import numpy as np
        print(f"[OK] NumPy {np.__version__}")
        return True
    except ImportError:
        print("[ERRO] NumPy nao instalado")
        return False

def check_torch():
    try:
        import torch
        gpu = torch.cuda.is_available()
        print(f"[OK] PyTorch {torch.__version__}")
        if gpu:
            name = torch.cuda.get_device_name(0)
            vram = torch.cuda.get_device_properties(0).total_memory / 1e9
            print(f"[OK] GPU: {name} ({vram:.1f} GB)")
        else:
            print("[--] GPU nao disponivel (CPU only)")
        return True
    except ImportError:
        print("[ERRO] PyTorch nao instalado")
        return False

def check_datasets():
    try:
        import datasets
        print(f"[OK] Datasets {datasets.__version__}")
        return True
    except ImportError:
        print("[--] Datasets nao instalado (opcional)")
        return True

def check_jupyter():
    try:
        import jupyter
        print(f"[OK] Jupyter instalado")
        return True
    except ImportError:
        print("[--] Jupyter nao instalado (opcional)")
        return True

def main():
    print(f"=== Verificacao do ambiente ===\n")
    results = [
        check_python(),
        check_numpy(),
        check_torch(),
        check_datasets(),
        check_jupyter(),
    ]
    print()
    if all(results):
        print("Ambiente pronto!")
    else:
        print("Corrija os erros acima antes de continuar.")
        sys.exit(1)

if __name__ == "__main__":
    main()
