#!/bin/bash
# ═══════════════════════════════════════════════════════
#  setup-docker.sh
#  Copies the right Dockerfile to each project folder
#  Run from: docker-portfolio/
#  Usage: bash setup-docker.sh
# ═══════════════════════════════════════════════════════

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$SCRIPT_DIR")"

echo "🐳 Setting up Dockerfiles for all projects..."
echo "Root: $ROOT"

# ── Flask projects (Typ A) ──────────────────────────
FLASK_PROJECTS=(
  "clinical-trial-bot"
  "sql-query-gen"
  "csv-ai-agent"
  "rag-chatbot"
  "prompt-manager"
  "nl2sql-banking"
  "language-coach"
  "sales-agent"
  "doc-intelligence"
)

for proj in "${FLASK_PROJECTS[@]}"; do
  TARGET="$ROOT/$proj"
  if [ -d "$TARGET" ]; then
    cp "$SCRIPT_DIR/Dockerfile.flask"  "$TARGET/Dockerfile"
    echo "  ✓ $proj — Flask Dockerfile"
  else
    echo "  ⚠ $proj — directory not found, skipping"
  fi
done

# ── Static projects (Typ B) ─────────────────────────
STATIC_PROJECTS=(
  "ai-job-assistant"
  "email-assistant"
  "portfolio"
)

for proj in "${STATIC_PROJECTS[@]}"; do
  TARGET="$ROOT/$proj"
  if [ -d "$TARGET" ]; then
    cp "$SCRIPT_DIR/Dockerfile.static" "$TARGET/Dockerfile"
    cp "$SCRIPT_DIR/nginx.conf"        "$TARGET/nginx.conf"
    echo "  ✓ $proj — Static/nginx Dockerfile"
  else
    echo "  ⚠ $proj — directory not found, skipping"
  fi
done

# ── React + Flask (Typ C) ───────────────────────────
REACT_FLASK_PROJECTS=(
  "project-kickstarter"
)

for proj in "${REACT_FLASK_PROJECTS[@]}"; do
  TARGET="$ROOT/$proj"
  if [ -d "$TARGET" ]; then
    cp "$SCRIPT_DIR/Dockerfile.react-flask" "$TARGET/Dockerfile"
    echo "  ✓ $proj — React+Flask multi-stage Dockerfile"
  else
    echo "  ⚠ $proj — directory not found, skipping"
  fi
done

echo ""
echo "✅ All Dockerfiles in place!"
echo ""
echo "Next steps:"
echo "  cd docker-portfolio"
echo "  docker compose build"
echo "  docker compose up -d"
echo ""
echo "Projects will be available at:"
echo "  http://localhost:8000  — Portfolio"
echo "  http://localhost:8001  — AI Job Assistant"
echo "  http://localhost:8002  — Clinical Trial Bot"
echo "  http://localhost:8003  — SQL Query Generator"
echo "  http://localhost:8004  — Email Assistant"
echo "  http://localhost:8005  — CSV AI Agent"
echo "  http://localhost:8006  — RAG Chatbot"
echo "  http://localhost:8007  — Prompt Manager"
echo "  http://localhost:8008  — NL2SQL Banking"
echo "  http://localhost:8009  — Language Coach"
echo "  http://localhost:8010  — Sales Agent"
echo "  http://localhost:8011  — Document Intelligence"
echo "  http://localhost:8012  — Project Kickstarter"
