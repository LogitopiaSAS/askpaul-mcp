# Paul for PowerPoint, Word and Excel

Turn meeting notes into a PowerPoint you can hand to a client. Start with a brief, reuse a slide deck or bring your client's own PowerPoint template. Open the canvas in a compatible assistant to reposition a drawing, edit a chart or change a headline. Your client can keep editing the .pptx file in PowerPoint.

[See a slide you can edit](https://askpaul.app/en/create-powerpoint-with-ai#pptx) · [Voir la démonstration en français](https://askpaul.app/creer-un-powerpoint-avec-ia#pptx)

The **Paul MCP server** works with **ChatGPT**, **Claude**, **OpenAI Codex** and other assistants that support remote MCP servers with OAuth. **Paul Pro** and **Paul Premium** include file creation and editing. Existing subscribers to Paul's connector-only plan keep their PowerPoint access. The canvas, attachments and Word and Excel tools depend on your assistant.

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
| **Interactive UI** | Embedded slide editor in clients that support MCP Apps |

> Sign in to Paul when your assistant asks to connect. No local installation or API key is needed.

---

## Capabilities

- **Corporate `.pptx` template fidelity:** Import your company's existing PowerPoint template (slide masters, layouts, theme colours, fonts, and logos) and compose on-brand slides inside it.
- **Interactive slide editor:** In clients that support MCP Apps, preview the slides and adjust text, layouts, tables, grouped shapes or charts in the conversation.
- **Editable PowerPoint exports:** Change a title, move a group of shapes or update the Excel data behind a native chart in PowerPoint. Imported pictures remain images you can replace. Anyone with the file can edit it in PowerPoint without a Paul account.
- **Word and Excel:** With Paul Pro or Paul Premium and an assistant that offers these tools, create a Word brief (`.docx`) or an Excel budget (`.xlsx`) with editable formulas. In ChatGPT, you can also revise a copy of an attached Word or Excel file. The original stays unchanged. Download the new file from the temporary link in the conversation.

---

## Connect Paul to Your AI Assistant

### Claude (Web & Desktop)
1. Open Paul in the [official Claude directory](https://claude.ai/directory/askpaul) and click **Connect**, **or** add a custom remote connector in Claude settings using `https://askpaul.app/api/mcp`.
2. Sign in with your Paul account to complete OAuth authorization.
3. Ask Claude to build or edit a PowerPoint presentation using Paul.

### ChatGPT
1. Open the [official Paul plugin page on ChatGPT](https://chatgpt.com/plugins/plugin_asdk_app_6aca63ea96f881919396ba820a5e9382) and install the plugin.
2. Authorize your Paul account via OAuth.
3. Mention `@Paul` in a conversation to create slides or export an editable `.pptx`. If your client supports MCP Apps, you can also open the slide editor.

### OpenAI Codex
- Open [Paul for Codex](https://chatgpt.com/plugins/plugin_asdk_app_6aca63ea96f881919396ba820a5e9382?open_in_app), or register the remote Streamable HTTP endpoint `https://askpaul.app/api/mcp` with OAuth in your Codex MCP configuration.

### Mistral, Dust & Other OAuth-Compatible MCP Clients
Add `https://askpaul.app/api/mcp` as a remote Streamable HTTP MCP server and complete the OAuth flow.

---

## What Paul adds to ChatGPT and Claude

If a sales number changes ten minutes before a meeting, ask Paul to update the chart, the takeaway and the speaker notes together. Open the exported .pptx in PowerPoint to check the underlying data or make a last-minute change.

To review the story, redesign the presentation or prepare speaker notes, ask to continue in Paul. In clients that offer this option, the link opens the saved presentation with a draft request. Paul waits for you to send it. Opening the link uses no Paul AI credits.

- Full comparison: [Paul vs ChatGPT and Claude for PowerPoint (EN)](https://askpaul.app/en/comparisons/paul-vs-chatgpt-claude) · [Paul, ChatGPT ou Claude (FR)](https://askpaul.app/comparaisons/paul-vs-chatgpt-claude)

---

## Editable `.pptx` Sample Presentations

Try **Minuit**. Open slide 3 in PowerPoint, select the chart and choose **Chart Design → Edit Data**. Change the two counts from 37 and 443 to 21 and 459. The chart redraws from the workbook. The headline is a separate text box you can edit. These French examples from **Paul Studio** are free to download without an account.

- **Zéphyr** (Retail launch, 7 slides) — [Download `.pptx`](https://askpaul.app/decouvrir/studio/zephyr/Paul-Studio-Zephyr.pptx)
- **Minuit** (Product committee, 10 slides) — [Download `.pptx`](https://askpaul.app/decouvrir/studio/minuit/Paul-Studio-Minuit.pptx)
- **Cinq Pétales** (Brand campaign, 9 slides) — [Download `.pptx`](https://askpaul.app/decouvrir/studio/cinq-petales/Paul-Studio-Cinq-Petales.pptx)
- **Quai Nord** (Logistics review, 7 slides) — [Download `.pptx`](https://askpaul.app/decouvrir/studio/quai-nord/Paul-Studio-Quai-Nord.pptx)
- **Éclipse** (Conference talk, 6 slides) — [Download `.pptx`](https://askpaul.app/decouvrir/studio/eclipse/Paul-Studio-Eclipse.pptx)

[Paul Studio](https://askpaul.app/en/studio) ([FR](https://askpaul.app/studio)) offers a one-off presentation service without a subscription. Send the team your content and brand guidelines to agree on the scope and delivery date. See the [agency & 24Slides comparison](https://askpaul.app/en/comparisons/powerpoint-agency-or-paul-studio).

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
