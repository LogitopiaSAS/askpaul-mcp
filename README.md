# Paul — PowerPoint, Word & Excel MCP Server & App

Official documentation and discovery repository for **Paul** ([askpaul.app](https://askpaul.app)), a remote **Model Context Protocol (MCP)** server with OAuth 2.1 authentication and an embedded interactive **MCP App** slide editor.

Connect Paul to **ChatGPT**, **Claude**, **OpenAI Codex**, **Mistral**, **Dust**, or any OAuth-compatible remote MCP client to create and edit native `.pptx` presentations inside your company's PowerPoint template — plus editable Word (`.docx`) and Excel (`.xlsx`) files.

- **Website:** [askpaul.app](https://askpaul.app) ([English](https://askpaul.app/en) · [Français](https://askpaul.app))
- **Setup guides:** [English](https://askpaul.app/en/use-cases/ai-assistant) · [Français](https://askpaul.app/cas-usage/assistant-ia)
- **Official Claude directory:** [claude.ai/directory/askpaul](https://claude.ai/directory/askpaul)
- **Official ChatGPT plugin:** [Paul on ChatGPT](https://chatgpt.com/plugins/plugin_asdk_app_6aca63ea96f881919396ba820a5e9382)
- **AI / LLM reference:** [`llms.txt`](https://askpaul.app/llms.txt) · [`llms-full.txt`](https://askpaul.app/llms-full.txt)

---

## Remote MCP Server Details

| Property | Value |
| --- | --- |
| **Remote MCP Endpoint** | `https://askpaul.app/api/mcp` |
| **Transport** | Streamable HTTP |
| **Authentication** | OAuth 2.1 (PKCE `S256`, Dynamic Client Registration) |
| **Protected Resource Metadata** | `https://askpaul.app/.well-known/oauth-protected-resource/api/mcp` |
| **OAuth Server Metadata** | `https://askpaul.app/.well-known/oauth-authorization-server/api/mcp/oauth` |
| **MCP Server Card (SEP-2127)** | `https://askpaul.app/.well-known/mcp/server-card.json` |
| **Interactive UI** | Embedded MCP App visual slide canvas editor |

> **Note:** Paul's MCP server is hosted remotely — there is no local binary to install or API key to paste manually. Authentication is handled via OAuth when you connect your assistant.

---

## Capabilities

- **Corporate `.pptx` template fidelity:** Import your company's existing PowerPoint template (slide masters, layouts, theme colours, fonts, and logos) and compose on-brand slides inside it.
- **Interactive MCP App canvas editor:** Preview generated slides directly inside supported AI conversations and adjust text, layout, tables, grouped shapes, or charts manually — with version history.
- **Native editable PowerPoint exports:** Text remains text, illustrations are built from grouped PowerPoint vector shapes, and charts carry embedded Excel workbooks. Anyone can open and edit the `.pptx` in Microsoft PowerPoint without a Paul account.
- **Word & Excel authoring:** Create editable `.docx` documents and `.xlsx` workbooks with live formulas alongside your presentations (on Paul Pro and Paul Premium plans).

---

## Connect Paul to Your AI Assistant

### Claude (Web & Desktop)
1. Open Paul in the [official Claude directory](https://claude.ai/directory/askpaul) and click **Connect**, **or** add a custom remote connector in Claude settings using `https://askpaul.app/api/mcp`.
2. Sign in with your Paul account to complete OAuth authorization.
3. Ask Claude to build or edit a PowerPoint presentation using Paul.

### ChatGPT
1. Open the [official Paul plugin page on ChatGPT](https://chatgpt.com/plugins/plugin_asdk_app_6aca63ea96f881919396ba820a5e9382) and install the plugin.
2. Authorize your Paul account via OAuth.
3. Mention `@Paul` in a conversation to create slides, open the interactive canvas editor, or export an editable `.pptx`.

### OpenAI Codex
- Open [Paul for Codex](https://chatgpt.com/plugins/plugin_asdk_app_6aca63ea96f881919396ba820a5e9382?open_in_app), or register the remote Streamable HTTP endpoint `https://askpaul.app/api/mcp` with OAuth in your Codex MCP configuration.

### Mistral, Dust & Other OAuth-Compatible MCP Clients
Add `https://askpaul.app/api/mcp` as a remote Streamable HTTP MCP server and complete the OAuth flow.

For clients that connect to remote OAuth MCP servers via `mcp-remote`:

```json
{
  "mcpServers": {
    "paul": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://askpaul.app/api/mcp"]
    }
  }
}
```

For clients with native Streamable HTTP MCP support:

```json
{
  "mcpServers": {
    "paul": {
      "type": "http",
      "url": "https://askpaul.app/api/mcp"
    }
  }
}
```

---

## Paul vs Standalone ChatGPT & Claude

ChatGPT and Claude can already generate basic `.pptx` files on their own. Connecting Paul adds corporate template fidelity, a manual visual canvas editor (web and MCP App), grouped vector illustrations, and native Excel-backed charts — without leaving your assistant.

- Full comparison: [Paul vs ChatGPT and Claude for PowerPoint (EN)](https://askpaul.app/en/comparisons/paul-vs-chatgpt-claude) · [Paul, ChatGPT ou Claude (FR)](https://askpaul.app/comparaisons/paul-vs-chatgpt-claude)

---

## Editable `.pptx` Sample Presentations

Inspect finished editable PowerPoint decks generated with Paul and human-reviewed by **Paul Studio** (fictional briefs, freely downloadable without an account):

- **Zéphyr** (Retail launch, 7 slides) — [Download `.pptx`](https://askpaul.app/decouvrir/studio/zephyr/Paul-Studio-Zephyr.pptx)
- **Minuit** (Product committee, 10 slides) — [Download `.pptx`](https://askpaul.app/decouvrir/studio/minuit/Paul-Studio-Minuit.pptx)
- **Cinq Pétales** (Brand campaign, 9 slides) — [Download `.pptx`](https://askpaul.app/decouvrir/studio/cinq-petales/Paul-Studio-Cinq-Petales.pptx)
- **Quai Nord** (Logistics review, 7 slides) — [Download `.pptx`](https://askpaul.app/decouvrir/studio/quai-nord/Paul-Studio-Quai-Nord.pptx)
- **Éclipse** (Conference talk, 6 slides) — [Download `.pptx`](https://askpaul.app/decouvrir/studio/eclipse/Paul-Studio-Eclipse.pptx)

Need a one-off, human-reviewed presentation delivered in 48 hours without a subscription? See [Paul Studio](https://askpaul.app/en/studio) ([FR](https://askpaul.app/studio)) and the [agency & 24Slides comparison](https://askpaul.app/en/comparisons/powerpoint-agency-or-paul-studio).

---

## Free Browser-Only PowerPoint Tools (No Account, No Upload)

These utilities run entirely in your browser on your own device:

- [Check whether a PowerPoint is editable](https://askpaul.app/en/is-my-powerpoint-editable)
- [Find numbers in PowerPoint slides, charts and notes](https://askpaul.app/en/find-numbers-in-powerpoint)
- [Compare two PowerPoint files](https://askpaul.app/en/compare-powerpoint)

---

## Pricing, Security & Publisher

- **Plans & pricing:** [askpaul.app/en/pricing](https://askpaul.app/en/pricing) ([FR](https://askpaul.app/tarifs))
- **Security & GDPR:** [askpaul.app/en/security](https://askpaul.app/en/security) ([FR](https://askpaul.app/securite))
- **Glossary (PowerPoint, OOXML & MCP):** [askpaul.app/en/glossary](https://askpaul.app/en/glossary) ([FR](https://askpaul.app/glossaire) · [DE](https://askpaul.app/de/glossar))
- **Publisher:** [Logitopia SAS](https://askpaul.app/en/about) (Paris, France)
- **Contact:** [hello@logitopia.fr](mailto:hello@logitopia.fr)

## License

The documentation and configuration examples in this repository are licensed under the [MIT License](LICENSE). The hosted Paul service and remote MCP server are proprietary to Logitopia SAS.
