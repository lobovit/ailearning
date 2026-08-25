# AI Learning

Repositorio de apoio a serie **AI Engineering from Scratch**.

Cada diretorio corresponde a um artigo da serie e contem os scripts, Dockerfiles e notebooks necessarios.

## Estrutura

```
ailearning/
├── 01-setup/          # Setup do ambiente (Python, Go, GPU, Docker)
├── 02-math/           # Matematica de IA (bazadas, gradientes, etc.)
├── 03-deep-learning/  # Redes neurais, backprop, PyTorch
├── 04-cv/             # Visao computacional (CNNs, deteccao, segmentacao)
├── 05-nlp/            # Processamento de linguagem (transformers, embeddings)
├── 06-speech/         # Audio e fala (Whisper, TTS)
├── 07-transformers/   # Transformers a fundo (atencao, GPT, BERT)
├── 08-generative/     # Modelos generativos (GANs, VAEs, diffusion)
└── 09-agents/         # Agentes multi-modelo, MCP, tools
```

## Quick start

### 01-setup (ambiente)

Linux/macOS:

```bash
cd 01-setup
bash scripts/setup.sh
source .venv/bin/activate
python scripts/verify.py
```

Windows:

```powershell
cd 01-setup
.\scripts\setup.ps1
.venv\Scripts\Activate.ps1
python scripts\verify.py
```

Docker (NVIDIA):

```bash
cd 01-setup
cp .env.example .env
docker compose -f docker-compose.nvidia.yml up -d
```

Docker (AMD):

```bash
cd 01-setup
cp .env.example .env
docker compose -f docker-compose.amd.yml up -d
```

Jupyter: http://localhost:8888

## Variaveis de ambiente

Copie `01-setup/.env.example` pra `01-setup/.env` e preencha suas chaves:

```
ANTHROPIC_API_KEY=sk-ant-...
OPENAI_API_KEY=sk-...
```

Nunca commite o arquivo `.env`.
