# Changelog

## 1.1.3 (2026-12-25)

- MartLLM no longer sells Claude models or OpenAI's GPT chat models, so nothing here names them as a choice.
- The skill sets every Claude Code model variable, so no request asks for a model that is not sold.

## 1.1.2 (2026-12-14)

- The repository moved to https://github.com/AL-Global-Org/martllm-codex-plugin (old links redirect). Install lines
  and links point there.

## 1.1.1 (2026-12-13)

- Skill synced with https://martllm.com/SKILL.md: lists `make_speech` (voice-over) and `upload_link`
  (send a picture from the computer with no key), and the sign-in page's button is now "Connect".

## 1.1.0 (2026-12-13)

- Uses the MartLLM key already saved on the computer (`~/.uberllm/key`, written by
  https://martllm.com/SKILL.md or `npx martllm init`): no sign-in needed. Without one, the browser
  sign-in works as before. A key exported as `MARTLLM_API_KEY` works the same way (sent as `X-Api-Key`).
- Moved to Codex's own plugin format (`.codex-plugin/plugin.json`, `.mcp.json`), which allows that.
- One-line install: `codex plugin marketplace add AL-Global-Org/martllm-codex-plugin && codex plugin add martllm@martllm && codex mcp login martllm`.

## 1.0.0 (2026-12-13)

- First release of the MartLLM plugin for Codex.
- `martllm` MCP server (`https://api.martllm.com/mcp/connect`): sign in once in the browser, then make
  and edit pictures, start videos and music, wait for jobs, and read your library, brand kits and balance.
- `martllm-prices` MCP server (`https://api.martllm.com/mcp/public`): models, prices and quotes with no account.
- Skill `martllm`: the MartLLM agent guide, the same as https://martllm.com/SKILL.md on 2026-12-13.
- Marketplace file `.agents/plugins/marketplace.json`, so `codex plugin marketplace add
  AL-Global-Org/martllm-codex-plugin` works.
