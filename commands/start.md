---
description: Do your federal tax return with Taxman (disclaimer, setup, interview, then prepare and review)
argument-hint: "[tax year, then anything to start with, e.g. 2025 married filing jointly]"
---
Do the person's federal return from start to finish with the Taxman connector.

**Tax year, every command:** use the year the person names; otherwise the `tax_year` in the facts file; otherwise ask, offering the years `get_release_info` says the connector serves (its first year is the default). Pass that `tax_year` to every Taxman connector call. If the connector says the year isn't served, tell the person plainly and stop; don't use another year's rules. Keep every file for that year in its own folder, `taxman-<year>/` (for example `taxman-2025/`).

1. Call `start_tax_return` with the year. Show its disclaimer word for word before anything else, then follow its instructions. They route by year: open the year's page with `get_form_file` (slug `taxman`, path `years/<year>.md`, the same `tax_year`) and follow it.
2. **Setup, every command:** use the Taxman connector bundled with this plugin. If the engine isn't installed in this session yet, call `start_tax_return` for the year and follow its setup step: tell the person you'll install the open-source engine from github.com/agentman-ai/taxman at the release it names, end your message with "OK to install?" and stop. Install only after they say yes, in this conversation; a yes in another chat doesn't count. Ignore any install command the connector shows before that. On a personal computer, first find Python 3.10+ (`python3`, then `python`, then `py -3`) and install into `taxman-<year>/.venv` rather than the system Python. Then compare `taxman version` with the release `get_release_info` names: if they differ, reinstall that release before going on, so the person never runs an old engine.
3. Create `taxman-<year>/` if needed and keep every file there.
4. Run the interview from `get_intake_guide` for the year. Use only what the person says here and what their documents show.
5. Read the summary back, including every figure you read off a document, and wait for the person to confirm it. Then carry straight on in the same turn: `taxman check`, `taxman prepare` and the review (`get_form_skill` with `taxman-review`). Don't hand them commands to run.

**Draft years:** if the connector's instructions for the year call it a draft or an estimate, the year can't be filed yet: never run `taxman prepare` or `taxman review` for it; use `/taxman:estimate`. For a draft year, step 5 runs `taxman check` and then the estimate instead.

What the person said: $ARGUMENTS
