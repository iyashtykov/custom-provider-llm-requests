# Custom LLM providers in Codio

Example settings for custom LLM providers in the organization settings and scripts that call them from a Codio box. The API key is your own key from the LLM vendor.

|         | openai  | anthropic | gemini | deepinfra |
|---------|------------|--------|--------|-----------|
| name | custom openai | custom anthropic | custom gemini | custom deepinfra |
| provider | openai | anthropic | gemini | deepinfra |
| endpoint | https://api.openai.com | https://api.anthropic.com | https://generativelanguage.googleapis.com | https://api.deepinfra.com |
| api key |  |  |  |  |
| authentication | Header | Header | Query param | Header |
| auth template | Authorization: Bearer {{apikey}} | x-api-key: {{apikey}} | key={{apikey}} | Authorization: Bearer {{apikey}} |
| endpoint environment variable | OPENAI_CUSTOM_URL | ANTHROPIC_CUSTOM_URL | GEMINI_CUSTOM_URL | DEEPINFRA_CUSTOM_URL |
| api key environment variable | OPENAI_CUSTOM_KEY | ANTHROPIC_CUSTOM_KEY | GEMINI_CUSTOM_KEY | DEEPINFRA_CUSTOM_KEY |
| subpath in url | /v1/chat/completions | /v1/messages | /v1beta/models/gemini-3.5-flash:generateContent | /v1/inference/meta-llama/Meta-Llama-3-8B-Instruct |

Enable the providers in the course, then import this repo into an assignment. The guide page has four "Check It!" free-text assessments; each runs one script with the student's answer as the prompt (`CODIO_FREE_TEXT_ANSWER`).

The scripts can also be run from the terminal, with the model as the first argument and the prompt as the second:

| script | example |
|---|---|
| `openai.sh` | `bash openai.sh gpt-5-mini "What is Codio?"` |
| `anthropic.sh` | `bash anthropic.sh claude-haiku-4-5 "What is Codio?"` |
| `gemini.sh` | `bash gemini.sh gemini-3.5-flash "What is Codio?"` |
| `deepinfra.sh` | `bash deepinfra.sh meta-llama/Meta-Llama-3-8B-Instruct "What is Codio?"` |

Each script prints only the answer text, or the error message and the raw response. Request bodies are built with `jq`, so quotes and new lines in the answer do not break the JSON.

Calls through the Codio LLM proxy (Codio keys, image, audio and video models) are in https://github.com/iyashtykov/llm-requests.
