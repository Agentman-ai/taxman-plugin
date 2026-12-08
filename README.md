<img src=".claude-plugin/icon.png" width="96" alt="Taxman">

# Taxman by Agentman: plugin for Claude

Do your 2025 U.S. federal Form 1040 in Claude, filled on the official IRS PDFs for print-and-mail filing. Free and open source. Beta; not tax advice. Read [DISCLAIMER.md](DISCLAIMER.md).

This repository is only the plugin: five slash commands and the Taxman connector. It holds no tax instructions and no engine, on purpose:

- **Instructions** come live from the Taxman connector (`https://taxman.agentman.ai/mcp`), which serves the current release.
- **The engine** is installed in Claude's code sandbox from [Agentman-ai/taxman](https://github.com/Agentman-ai/taxman) at the release the connector names. Claude asks before installing it.

So installing or updating this plugin never leaves you on old tax rules. The skills, the engine, the benchmark and the release notes live in [Agentman-ai/taxman](https://github.com/Agentman-ai/taxman).

## Install

**Claude (web and desktop):** **Customize** → **Plugins** → **Add** → **Add marketplace** → **Add from a repository** → `Agentman-ai/taxman-plugin`. On **Discover**, select **Taxman** and click **Add**. Code execution must be on, with network access to github.com.

**Claude Code:**
```
/plugin install taxman --marketplace Agentman-ai/taxman-plugin
```
On older Claude Code versions, add the marketplace first: `/plugin marketplace add Agentman-ai/taxman-plugin`, then `/plugin install taxman`.

## Commands

| Command | What it does |
|---|---|
| `/taxman:start` | Shows the disclaimer, interviews you from your documents, reads every figure back for your confirmation, then prepares and reviews the return |
| `/taxman:check` | Checks `facts.json` for misspelled or unsupported keys |
| `/taxman:prepare` | Computes the return and fills the IRS PDFs |
| `/taxman:review` | Checks the prepared return before you file: open questions, figures traced to your documents, the filled PDFs read back |
| `/taxman:try-irs` | Runs IRS e-file test scenario 8, 12 or 13 and compares every line |

## Privacy

Everything you share stays in your Claude conversation and its code sandbox. See [PRIVACY.md](PRIVACY.md).

## License

Apache License 2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE). AGENTMAN is a registered trademark of Chain of Agents, Inc.; see [TRADEMARKS.md](TRADEMARKS.md).
