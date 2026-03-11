#!/usr/bin/env bash
set -euo pipefail

# Prints a quick task status overview.
# Usage:
#   ./.ai-studio/scripts/status.sh
#   ./.ai-studio/scripts/status.sh todo
#   ./.ai-studio/scripts/status.sh in-progress

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
TASK_DIR="${ROOT_DIR}/.ai-studio/tasks"

FILTER="${1:-}"

if [[ ! -d "$TASK_DIR" ]]; then
  echo "ERROR: Task directory not found at: $TASK_DIR"
  exit 1
fi

FILES=$(ls -1 "${TASK_DIR}" | grep -E '^TASK-[0-9]{3}\.md$' || true)
if [[ -z "$FILES" ]]; then
  echo "No tasks found in ${TASK_DIR}"
  exit 0
fi

printf "%-10s | %-13s | %-18s | %s\n" "ID" "STATUS" "OWNER" "TITLE"
printf -- "-----------|---------------|--------------------|------------------------------\n"

for f in $FILES; do
  path="${TASK_DIR}/${f}"

  id=$(grep -m1 '^ID:' "$path" | sed -E 's/^ID:\s*//')
  status=$(grep -m1 '^Status:' "$path" | sed -E 's/^Status:\s*//')
  owner=$(grep -m1 '^Owner Agent:' "$path" | sed -E 's/^Owner Agent:\s*//')
  title=$(grep -m1 '^# TASK:' "$path" | sed -E 's/^# TASK:\s*//')

  if [[ -n "$FILTER" && "$status" != "$FILTER" ]]; then
    continue
  fi

  printf "%-10s | %-13s | %-18s | %s\n" "$id" "$status" "$owner" "$title"
done