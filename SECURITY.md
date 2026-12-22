# Security policy

## What this repository is

The MartLLM Codex plugin: a plugin manifest, one skill and two MCP server
definitions. It holds no server code of its own. Calls go to the hosted MartLLM
API at `api.martllm.com`; the small `http_headers_helper` reads the user's key
from `~/.uberllm/key` and prints it as a bearer header.

## Reporting a vulnerability

Email **security@martllm.com** with:

- what you found and where (plugin file, or the API endpoint),
- how to reproduce it, and
- whether it exposes data or costs money.

Please do not open a public issue for a vulnerability before we reply. If a
report is about a third-party package the plugin asks for, tell us anyway and
we will pass it on.

## What to expect

- We acknowledge within 2 working days.
- We aim to have a fix or a mitigation within 10 working days, and we will tell
  you the schedule if it takes longer.
- We credit you in the fix commit or the CHANGELOG unless you ask us not to.

## Scope

In scope: this plugin repository, the hosted MCP endpoints it points to
(`api.martllm.com/mcp`, `/mcp/public`, `/mcp/connect`), key handling in the
helper, and anything that lets one account read another's data or spend.

Out of scope: the models themselves (they run at third parties), denial of
service by volume, and findings that need a compromised local machine.

## Key handling

Keys are never committed. The key lives in `~/.uberllm/key` on the user's own
machine and is sent only to `api.martllm.com` over HTTPS. `martllm-prices`
reads the public price catalogue and needs no key.
