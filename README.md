# MartLLM plugin for Codex

```sh
codex plugin marketplace add al-global-tech/martllm-codex-plugin && codex plugin add martllm@martllm && codex mcp login martllm
```

Then ask Codex: "make a 5-second video of a cat surfing and save it here".
The first time, press **Allow** in the browser that opens.

## More

Make pictures, videos, voice-overs and music from Codex with one MartLLM account, and see what any
model costs before you spend.

- **Already set MartLLM up on this computer** (with https://martllm.com/SKILL.md or `npx martllm init`,
  which save your key in `~/.uberllm/key`)? The plugin uses that key by itself: leave off
  `&& codex mcp login martllm`, and there is nothing to approve.
- **From the Codex app or the `/plugins` menu in the Codex terminal**, add the marketplace with the
  first command, then install MartLLM there: Codex opens the MartLLM sign-in page by itself.
- The price catalog works right away, with no key and no sign-in.

### What you get

| Part | What it does |
| --- | --- |
| MCP server `martllm` (`https://api.martllm.com/mcp/connect`) | With your saved key or sign-in: make and edit pictures, start videos (one or up to 20 at once) and music, wait for a job, see your library, brand kits and balance. Tools that spend say so in their description and are marked as not read-only, so by default Codex asks you before it runs one. |
| MCP server `martllm-prices` (`https://api.martllm.com/mcp/public`) | No account: list models with their prices, read one model's options, and price an image, video, music or speech request without making anything. |
| Skill `martllm` | Teaches Codex how to pick a model, price a request first, make it, wait for it and save the file in your project; also voice-overs and 3D models through the MartLLM API, and adding MartLLM to your own app when you ask for that. The same guide as https://martllm.com/SKILL.md. |

Ask in plain words, for example:

- "What would an 8-second Veo 3.1 clip cost on MartLLM? Don't start it."
- "Make 4 product photos of my bottle on a marble table and save them in ./images."
- "Turn hero.png into a 5-second Seedance 2.5 video."

Every tool: https://martllm.com/docs/mcp. Setup guide: https://martllm.com/docs/codex.

## Good to know

- **Pictures on your computer.** The `edit_image` and `image_to_video` tools take a web link, not a
  file path. For a file in your project, Codex sends it through the MartLLM API with your key
  (`MARTLLM_API_KEY`) instead; the skill shows it how.
- **No browser on this machine** (a server or container): `codex mcp login martllm --no-browser`
  prints the sign-in link. Open it anywhere, press **Allow**, then paste the address your browser
  ends on back into the terminal.
- **Which account is used.** The sign-in, if you did one; otherwise the key saved in
  `~/.uberllm/key`. To switch from the sign-in to the saved key, run `codex mcp logout martllm`.
- **A key in `MARTLLM_API_KEY` only** (scripts, CI, no saved key file): put this in
  `~/.codex/config.toml` (a key from https://martllm.com/dashboard/keys). It replaces the plugin's
  `martllm` server.

  ```toml
  [mcp_servers.martllm]
  url = "https://api.martllm.com/mcp/connect"
  bearer_token_env_var = "MARTLLM_API_KEY"
  ```

- **`codex exec` (no one to press yes).** Codex refuses tools that spend when it cannot ask you. To
  let them run, allow them for this server, and give the sandbox network access so files can be
  downloaded:

  ```toml
  [plugins."martllm@martllm".mcp_servers.martllm]
  default_tools_approval_mode = "approve"   # or set it on [mcp_servers.martllm] when you use a key
  ```

  ```sh
  codex exec -s workspace-write -c sandbox_workspace_write.network_access=true "Make ..." < /dev/null
  ```

  Ask for a `max_cost` in the prompt ("never spend more than 30 cents"): MartLLM refuses a request
  that could cost more and charges nothing.
- **"Authentication required" / "Auth required"** means the sign-in was disconnected or the key is
  wrong. Run `codex mcp logout martllm` and `codex mcp login martllm`, or check the key.

## Update or remove

```sh
codex plugin marketplace upgrade martllm     # get the newest version
codex plugin remove martllm@martllm          # uninstall
codex plugin marketplace remove martllm      # forget the marketplace
```

To disconnect Codex from your account, open https://martllm.com/dashboard/apps and remove it there.
That page also shows what it spent and lets you set a monthly limit.

## Costs

MartLLM is prepaid. Each request costs what its provider charged for it, and the price is shown
before anything is made; requests that fail are not billed. Adding credit by card costs 5.5% + $0.50.
Requests sent through MartLLM are served by third-party providers. Prices: https://martllm.com/pricing.

## Privacy, terms and support

- Privacy policy: https://martllm.com/privacy
- Terms: https://martllm.com/terms
- Support: contact@martllm.com, https://martllm.com/contact

MartLLM is operated by MartLLM, Inc. This plugin is MIT licensed.
