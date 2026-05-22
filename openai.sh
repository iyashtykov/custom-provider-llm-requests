#!/bin/bash

SUB_PATH=/v1/chat/completions
LLM_URL=$OPENAI_CUSTOM_URL$SUB_PATH
LLM_MODEL="gpt-4o"

curl -X POST $LLM_URL \
  -H "Authorization: Bearer $OPENAI_CUSTOM_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model": "'"$LLM_MODEL"'", "messages": [{"role": "system", "content": "'"$CODIO_FREE_TEXT_ANSWER"'" }]}'