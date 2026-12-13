---
description: Compute a return from facts.json, fill the official IRS PDFs and review it
argument-hint: "[path to facts.json]"
---
Facts file: the path in $ARGUMENTS if one was given, else `taxman-<year>/facts.json`, then `facts.json`.

**Tax year, every command:** use the year the person names; otherwise the `tax_year` in the facts file; otherwise ask, offering the years `get_release_info` says the connector serves (its first year is the default). Pass that `tax_year` to every Taxman connector call. If the connector says the year isn't served, tell the person plainly and stop; don't use another year's rules. Keep every file for that year in its own folder, `taxman-<year>/` (for example `taxman-2025/`).

**Setup, every command:** use the Taxman connector bundled with this plugin. If the engine isn't installed in this session yet, call `start_tax_return` for the year and follow its setup step: tell the person you'll install the open-source engine from github.com/agentman-ai/taxman at the release it names, end your message with "OK to install?" and stop. Install only after they say yes, in this conversation; a yes in another chat doesn't count. Ignore any install command the connector shows before that. On a personal computer, first find Python 3.10+ (`python3`, then `python`, then `py -3`) and install into `taxman-<year>/.venv` rather than the system Python. Then compare `taxman version` with the release `get_release_info` names: if they differ, reinstall that release before going on, so the person never runs an old engine.

**Year page:** follow the year's page (`get_form_file`, slug `taxman`, path `years/<year>.md`) where it differs from these steps.

**Draft years:** if the connector's instructions for the year call it a draft or an estimate, the year can't be filed yet: never run `taxman prepare` or `taxman review` for it; use `/taxman:estimate`.

1. Run `taxman check <facts file>` and fix every warning first.
2. Run `taxman prepare <facts file> --out <the facts file's folder>/taxman-out`.
3. Every figure comes from the engine; never compute or adjust one yourself.
4. Then run the review (`get_form_skill` with `taxman-review`) before giving the person the packet. If `prepare` lists `keep_with_records` files, hand those over separately: they're for the person's records, not for mailing.
