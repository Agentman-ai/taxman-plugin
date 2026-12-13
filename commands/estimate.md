---
description: Estimate a tax year that can't be filed yet (what you'll owe, what to pay, year-end what-ifs)
argument-hint: "[tax year or path to facts.json]"
---
Facts file: the path in $ARGUMENTS if one was given, else `taxman-<year>/facts.json`, then `facts.json`.

**Tax year, every command:** use the year the person names; otherwise the `tax_year` in the facts file; otherwise ask, offering the years `get_release_info` says the connector serves (its first year is the default). Pass that `tax_year` to every Taxman connector call. If the connector says the year isn't served, tell the person plainly and stop; don't use another year's rules. Keep every file for that year in its own folder, `taxman-<year>/` (for example `taxman-2025/`).

**Setup, every command:** use the Taxman connector bundled with this plugin. If the engine isn't installed in this session yet, call `start_tax_return` for the year and follow its setup step: tell the person you'll install the open-source engine from github.com/agentman-ai/taxman at the release it names, end your message with "OK to install?" and stop. Install only after they say yes, in this conversation; a yes in another chat doesn't count. Ignore any install command the connector shows before that. On a personal computer, first find Python 3.10+ (`python3`, then `python`, then `py -3`) and install into `taxman-<year>/.venv` rather than the system Python. Then compare `taxman version` with the release `get_release_info` names: if they differ, reinstall that release before going on, so the person never runs an old engine.

This is for a year the connector marks as a draft: an estimate, not a return. Call `start_tax_return` for the year and show its disclaimer word for word. Then open the year's page with `get_form_file` (slug `taxman`, path `years/<year>.md`, the same `tax_year`; for example `years/2026.md`) and follow it: the intake it asks for, `taxman check`, then `taxman estimate`, including what's left to pay by the date it names. Never run `taxman prepare` or `taxman review` for a draft year. If the connector doesn't serve the year yet, say so and stop.

Report what the estimate returns in plain words, with its label that this is an estimate only, and say which parts of the person's situation it doesn't cover. Every figure comes from the engine; for a what-if, change the facts file and rerun rather than adjusting a figure yourself.
