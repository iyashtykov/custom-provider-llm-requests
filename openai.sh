#!/bin/bash

# Chat completion through a custom OpenAI provider (own API key).
# Usage: bash openai.sh [model] [prompt]
MODEL="${1:-gpt-4o}"
PROMPT="${2:-${CODIO_FREE_TEXT_ANSWER:-Say hello in one sentence}}"
LLM_URL="${OPENAI_CUSTOM_URL%/}/v1/chat/completions"

body=$(jq -n --arg m "$MODEL" --arg p "$PROMPT" \
  '{model: $m, messages: [{role: "user", content: $p}]}')

echo "--- POST $LLM_URL (model $MODEL) ---"
response=$(curl -sS -X POST "$LLM_URL" \
  -H "Authorization: Bearer $OPENAI_CUSTOM_KEY" \
  -H "Content-Type: application/json" \
  -d "$body")

answer=$(jq -r '.choices[0].message.content // empty' <<<"$response" 2>/dev/null)
if [[ -n "$answer" ]]; then
  echo "$answer"
else
  echo "Error ($MODEL): $(jq -r '.error.message // empty' <<<"$response" 2>/dev/null)"
  echo "$response" | head -c 1000
  exit 1
fi
