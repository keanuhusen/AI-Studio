#!/usr/bin/env bash
set -euo pipefail

# Creates a new TASK-### file from the template.
# Usage:
#   ./.ai-studio/scripts/new-task.sh "Implement admissions visit form"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
TASK_DIR="${ROOT_DIR}/.ai-studio/tasks"
TEMPLATE="${TASK_DIR}/template.task.md"

if [[ ! -f "$TEMPLATE" ]]; then
  echo "ERROR: Task template not found at: $TEMPLATE"
  exit 1
fi

TITLE="${1:-}"
if [[ -z "$TITLE" ]]; then
  echo "Usage: $0 \"Task title\""
  exit 1
fi

# Find next available task number
LAST_NUM=$(ls -1 "${TASK_DIR}" 2>/dev/null | grep -E '^TASK-[0-9]{3}\.md$' | sed -E 's/^TASK-([0-9]{3})\.md$/\1/' | sort | tail -n 1 || true)
if [[ -z "${LAST_NUM}" ]]; then
  NEXT_NUM="001"
else
  NEXT_INT=$((10#${LAST_NUM} + 1))
  NEXT_NUM=$(printf "%03d" "${NEXT_INT}")
fi

NEW_FILE="${TASK_DIR}/TASK-${NEXT_NUM}.md"

# Copy template
cp "$TEMPLATE" "$NEW_FILE"

# Replace placeholders
# - Update header title
# - Update ID
# Note: Keep Owner/Status defaults for the orchestrator to set.
perl -0777 -i -pe "s/# TASK: <Short Title>/# TASK: ${TITLE}/g; s/ID: TASK-001/ID: TASK-${NEXT_NUM}/g" "$NEW_FILE"

echo "Created: ${NEW_FILE}"