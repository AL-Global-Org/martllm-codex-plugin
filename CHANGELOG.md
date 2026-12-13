# Changelog

## 1.1.0 (2026-12-13)

- Uses the MartLLM key already saved on the computer (`~/.uberllm/key`, written by
  https://martllm.com/SKILL.md or `npx martllm init`): no sign-in needed. Without one, the browser
  sign-in works as before.
- Moved to Codex's own plugin format (`.codex-plugin/plugin.json`, `.mcp.json`), which allows that.
- One-line install: `codex plugin marketplace add al-global-tech/martllm-codex-plugin && codex plugin add martllm@martllm && codex mcp login martllm`.

## 1.0.0 (2026-12-13)

- First release of the MartLLM plugin for Codex.
- `martllm` MCP server (`https://api.martllm.com/mcp/connect`): sign in once in the browser, then make
  and edit pictures, start videos and music, wait for jobs, and read your library, brand kits and balance.
- `martllm-prices` MCP server (`https://api.martllm.com/mcp/public`): models, prices and quotes with no account.
- Skill `martllm`: the MartLLM agent guide, the same as https://martllm.com/SKILL.md on 2026-12-13.
- Marketplace file `.agents/plugins/marketplace.json`, so `codex plugin marketplace add
  al-global-tech/martllm-codex-plugin` works.
