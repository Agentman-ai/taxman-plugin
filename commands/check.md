---
description: Check facts.json for keys the Taxman engine would ignore and answers it still needs
argument-hint: "[path to facts.json]"
---
Facts file: the path in $ARGUMENTS if one was given, else `taxman-<year>/facts.json`, then `facts.json`. If none exists, ask for it.

**Tax year, every command:** use the year the person names; otherwise the `tax_year` in the facts file; otherwise ask, offering the years `get_release_info` says the connector serves (its first year is the default). Pass that `tax_year` to every Taxman connector call. If the connector says the year isn't served, tell the person plainly and stop; don't use another year's rules. Keep every file for that year in its own folder, `taxman-<year>/` (for example `taxman-2025/`).

**Setup, every command:** use the Taxman connector bundled with this plugin. If the engine isn't installed in this session yet, call `start_tax_return` for the year and follow its setup step: tell the person you'll install the open-source engine from github.com/agentman-ai/taxman at the release it names, end your message with "OK to install?" and stop. Install only after they say yes, in this conversation; a yes in another chat doesn't count. Ignore any install command the connector shows before that. On a personal computer, first find Python 3.10+ (`python3`, then `python`, then `py -3`) and install into `taxman-<year>/.venv` rather than the system Python. Then compare `taxman version` with the release `get_release_info` names: if they differ, reinstall that release before going on, so the person never runs an old engine.

Run `taxman check <facts file>`. Explain each warning in plain words and fix it in the facts file (a misspelled key, or a question to ask the person). Rerun until there are no warnings.
