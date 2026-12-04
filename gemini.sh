#!/bin/bash

# Gemini generateContent through a custom Gemini provider (key as a query param).
# Usage: bash gemini.sh [model] [prompt]
MODEL="${1:-gemini-3.5-flash}"
PROMPT="${2:-${CODIO_FREE_TEXT_ANSWER:-Say hello in one sentence}}"
LLM_URL="${GEMINI_CUSTOM_URL%/}/v1beta/models/$MODEL:generateContent"

body=$(jq -n --arg p "$PROMPT" '{contents: [{parts: [{text: $p}]}]}')

echo "--- POST $LLM_URL (model $MODEL) ---"
response=$(curl -sS -X POST "$LLM_URL?key=$GEMINI_CUSTOM_KEY" \
  -H "Content-Type: application/json" \
  -d "$body")

answer=$(jq -r '[.candidates[0].content.parts[]?.text // empty] | join("") // empty' <<<"$response" 2>/dev/null)
if [[ -n "$answer" ]]; then
  echo "$answer"
else
  echo "Error ($MODEL): $(jq -r '.error.message // empty' <<<"$response" 2>/dev/null)"
  echo "$response" | head -c 1000
  exit 1
fi
