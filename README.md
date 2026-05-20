# 🐳 Docker Portfolio Setup

Run all 12 AI projects with a single command.

## Quick Start

```bash
# 1. From the root of the portfolio folder, go to docker-portfolio
cd docker-portfolio

# 2. Copy Dockerfiles to all projects
bash setup-docker.sh

# 3. Build and start all containers
docker compose build
docker compose up -d

# 4. Check status
docker compose ps
```

## Project URLs

| Port | Project |
|------|---------|
| :8000 | 🌐 Portfolio |
| :8001 | ⚡ AI Job Assistant |
| :8002 | 🔬 Clinical Trial Bot |
| :8003 | 🗄️ SQL Query Generator |
| :8004 | ✉️ Email Assistant |
| :8005 | 📊 CSV AI Agent |
| :8006 | 🧠 RAG Chatbot |
| :8007 | 📝 Prompt Manager |
| :8008 | 🏦 NL2SQL Banking |
| :8009 | 🎓 Language Coach |
| :8010 | 🎯 Sales Agent |
| :8011 | 📄 Document Intelligence |
| :8012 | 🚀 Project Kickstarter |

## Useful Commands

```bash
# Start all
docker compose up -d

# Stop all
docker compose down

# Rebuild one project after changes
docker compose build sql-query-gen
docker compose up -d sql-query-gen

# View logs
docker compose logs -f sales-agent

# Check all running
docker compose ps

# Remove all containers + volumes
docker compose down -v
```

## Dockerfile Types

| Type | Projects | Base image |
|------|----------|-----------|
| `Dockerfile.flask` | 9 Flask backends | `python:3.12-slim` |
| `Dockerfile.static` | 3 static sites | `nginx:alpine` |
| `Dockerfile.react-flask` | project-kickstarter | Multi-stage: `node:20-slim` + `python:3.12-slim` |

## Folder Structure

```
docker-portfolio/
├── docker-compose.yml       ← orchestrates all 12 services
├── setup-docker.sh          ← copies Dockerfiles to each project
├── Dockerfile.flask         ← for Python/Flask projects
├── Dockerfile.static        ← for static HTML projects (nginx)
├── Dockerfile.react-flask   ← multi-stage for React+Flask
├── nginx.conf               ← nginx config for static projects
└── README.md

../ai-job-assistant/         ← gets Dockerfile.static
../clinical-trial-bot/       ← gets Dockerfile.flask
../sql-query-gen/            ← gets Dockerfile.flask
... (etc)
../project-kickstarter/      ← gets Dockerfile.react-flask
```
