#!/bin/bash

# Anthropic Messages API through a custom Anthropic provider (own API key).
# Usage: bash anthropic.sh [model] [prompt]
MODEL="${1:-claude-sonnet-5-5}"
PROMPT="${2:-${CODIO_FREE_TEXT_ANSWER:-Say hello in one sentence}}"
LLM_URL="${ANTHROPIC_CUSTOM_URL%/}/v1/messages"

body=$(jq -n --arg m "$MODEL" --arg p "$PROMPT" \
  '{model: $m, max_tokens: 500, messages: [{role: "user", content: $p}]}')

echo "--- POST $LLM_URL (model $MODEL) ---"
response=$(curl -sS -X POST "$LLM_URL" \
  -H "x-api-key: $ANTHROPIC_CUSTOM_KEY" \
  -H "Content-Type: application/json" \
  -H "anthropic-version: 2023-06-01" \
  -d "$body")

answer=$(jq -r '[.content[]? | select(.type == "text") | .text] | join("") // empty' <<<"$response" 2>/dev/null)
if [[ -n "$answer" ]]; then
  echo "$answer"
else
  echo "Error ($MODEL): $(jq -r '.error.message // empty' <<<"$response" 2>/dev/null)"
  echo "$response" | head -c 1000
  exit 1
fi
