# AgriSathi — AI-Powered Smart Agriculture Assistant

A full-stack, mobile-first, multilingual (**Telugu, English, Hindi**) smart agriculture web application tailored for farmers in **Telangana, India**.

Built with **React + Vite + Tailwind CSS + Chart.js**, **FastAPI + SQLAlchemy (PostgreSQL)**, **MobileNetV2/EfficientNet CV pipeline**, **modular LLM integration (Anthropic / Gemini / OpenAI)**, **Open-Meteo live weather**, **ICAR-aligned soil intelligence**, and **Web Speech API voice assistant (`AgriBot`)**.

---

## Project Structure

```text
agrisathi/
├── frontend/                   # React 18 + Vite 6 + Tailwind CSS v4 + Chart.js
│   ├── src/
│   │   ├── components/         # Layout, UI primitives, Chart.js visualizations
│   │   ├── hooks/              # useAuth, useI18n, useVoice (Web Speech API)
│   │   ├── i18n/               # Telugu (te), English (en), Hindi (hi) translations
│   │   ├── pages/              # All 10 pages (Landing, Auth, Dashboard, Disease, ...)
│   │   ├── services/           # Centralized API client
│   │   ├── App.jsx
│   │   └── main.jsx
│   └── package.json
├── backend/                    # Python FastAPI REST API + ORM + AI services
│   ├── app/
│   │   ├── api/                # Routes & auth dependencies
│   │   ├── ai/                 # CV model service, multi-provider LLM, knowledge base
│   │   ├── database/           # SQLAlchemy engine & session (PostgreSQL / SQLite dev)
│   │   ├── models/             # ORM entities
│   │   ├── schemas/            # Pydantic v2 validation schemas
│   │   ├── services/           # Auth, soil, crop, weather, assistant, market
│   │   ├── config.py
│   │   └── main.py
│   ├── tests/                  # Automated unit tests
│   ├── requirements.txt
│   └── .env.example
├── ml/                         # Standalone ML & agronomic engines
│   ├── disease_detection/      # Labels & EfficientNet/MobileNetV2 fine-tuning script
│   ├── soil_analysis/          # ICAR / Soil Health Card threshold engine
│   └── crop_recommendation/    # Telangana Kharif / Rabi / Summer crop engine
├── docs/                       # Architecture, API reference, safety & sources
└── README.md
```

---

## Prerequisites

- **Python 3.11 or 3.12** *(strongly recommended for PyTorch / `transformers` wheels; newer versions like 3.15 may lack prebuilt ML wheels)*
- **Node.js 18+** & `npm`
- **PostgreSQL 14+** *(optional for local testing — if `DATABASE_URL` is blank, AgriSathi automatically uses a local SQLite dev database)*

---

## Quick Start

### 1. Backend Setup

```bash
cd backend
python -m venv .venv
# Windows PowerShell:
.venv\Scripts\Activate.ps1
# Linux / macOS:
# source .venv/bin/activate

pip install -r requirements.txt
copy .env.example .env      # On macOS/Linux: cp .env.example .env
```

Edit `backend/.env` and configure what you need:
- `JWT_SECRET_KEY`: Generate with `python -c "import secrets; print(secrets.token_urlsafe(32))"`
- `DATABASE_URL`: `postgresql+psycopg2://postgres:password@localhost:5432/agrisathi` *(leave empty for local SQLite dev DB)*
- One LLM key (optional, enables live AI responses instead of demo KB mode):
  - `ANTHROPIC_API_KEY=...`
  - or `GEMINI_API_KEY=...`
  - or `OPENAI_API_KEY=...`
- `MARKET_API_KEY`: Optional `data.gov.in` AGMARKNET API key for live mandi prices.

Run the API server from the `backend/` folder:

```bash
uvicorn app.main:app --reload --port 8000
```

- Health check: http://localhost:8000/api/health
- Swagger API Docs: http://localhost:8000/docs

### 2. Frontend Setup

```bash
cd frontend
npm install
npm run dev
```

Open http://localhost:5173 in Chrome or Edge (recommended for Telugu/Hindi/English Web Speech API voice input & playback).

Vite automatically proxies `/api/*` requests to `http://localhost:8000`.

### 3. Run Unit Tests

From the `agrisathi/` root directory:

```bash
python -m unittest discover -s backend/tests -v
```

---

## All 10 Pages Included

1. **Landing Page** — Modern forest-green hero, feature cards, responsible AI principles
2. **Login & Registration** — Salted PBKDF2 passwords, HS256 JWT auth, Telangana farm onboarding
3. **Farmer Dashboard** — Location weather, scan KPIs, Chart.js crop health & soil charts, alerts, quick actions
4. **Crop Disease Detection** — Drag-and-drop & mobile camera capture, preview, confidence bars, honest low-confidence handling
5. **Treatment Recommendations** — Verified ICAR/PJTSAU preventive, organic & IPM library + CIB&RC safety policy
6. **Soil Intelligence** — Lab pH/N/P/K/OC/EC analyzer, Chart.js nutrient chart, optional exploratory soil photo with disclaimer
7. **Crop Recommendation** — Kharif, Rabi & Summer Telangana crop matching with live weather & rotation scoring
8. **Weather Dashboard** — Live Open-Meteo current + 7-day forecast, Chart.js temp/rain charts, IMD-calibrated alerts
9. **AI Voice Assistant (`AgriBot`)** — Telugu/English/Hindi mic button (STT), TTS playback, sample questions, chat history
10. **Farmer Profile & History** — Edit farm profile, tabbed history for disease scans, soil reports, crop plans, and chats

---

## Honest Limitations & Safety

- Pretrained PlantVillage models cover tomato, potato, maize, pepper/chilli, apple, and grape. Accurate field detection for **paddy (rice)** and **cotton** requires fine-tuning on local Telangana datasets (blueprint provided in `ml/disease_detection/train_pipeline.py`).
- Ordinary soil photos **cannot** determine laboratory NPK, pH, EC, or OC values.
- AgriSathi **never** fabricates disease diagnoses, weather forecasts, mandi prices, or pesticide names/dosages.
- Open-Meteo's free API is intended for non-commercial use.
- See [docs/safety_and_sources.md](docs/safety_and_sources.md) and [docs/api.md](docs/api.md) for details.
