#!/bin/bash

# DeepInfra inference API through a custom DeepInfra provider (own API key).
# Usage: bash deepinfra.sh [model] [prompt]
MODEL="${1:-meta-llama/Meta-Llama-3-8B-Instruct}"
PROMPT="${2:-${CODIO_FREE_TEXT_ANSWER:-Say hello in one sentence}}"
LLM_URL="${DEEPINFRA_CUSTOM_URL%/}/v1/inference/$MODEL"

# Llama 3 chat template around the prompt
body=$(jq -n --arg p "$PROMPT" '{
  input: ("<|begin_of_text|><|start_header_id|>user<|end_header_id|>\n\n" + $p
          + "<|eot_id|><|start_header_id|>assistant<|end_header_id|>\n\n"),
  stop: ["<|eot_id|>"],
  stream: false}')

echo "--- POST $LLM_URL ---"
response=$(curl -sS -X POST "$LLM_URL" \
  -H "Authorization: Bearer $DEEPINFRA_CUSTOM_KEY" \
  -H "Content-Type: application/json" \
  -d "$body")

answer=$(jq -r '.results[0].generated_text // empty' <<<"$response" 2>/dev/null)
if [[ -n "$answer" ]]; then
  echo "$answer"
else
  echo "Error ($MODEL): $(jq -r '.error.message // .detail // empty' <<<"$response" 2>/dev/null)"
  echo "$response" | head -c 1000
  exit 1
fi
