#!/usr/bin/env bash
# The plugin holds only commands, its manifests and the connector. Instructions and the engine come from the connector.
set -u; fail=0; cd "$(dirname "$0")/.."
for c in commands/*.md; do
  head -5 "$c" | grep -q '^description:' || { echo "$c: missing description"; fail=1; }
done
grep -l 'CLAUDE_PLUGIN_ROOT' commands/*.md && { echo "commands must use the connector, not plugin files"; fail=1; }
python3 -c "import json; m=json.load(open('.mcp.json'))['mcpServers']['taxman']; assert m['url']=='https://taxman.agentman.ai/mcp'" || { echo ".mcp.json must point at the Taxman connector"; fail=1; }
extra=$(git ls-files 2>/dev/null || find . -type f -not -path './.git/*' | sed 's|^\./||')
bad=$(echo "$extra" | grep -v -E '^(commands/[a-z-]+\.md|\.claude-plugin/(plugin|marketplace)\.json|\.claude-plugin/icon\.(png|svg)|\.mcp\.json|\.github/workflows/[a-z-]+\.yml|scripts/check\.sh|README\.md|PRIVACY\.md|DISCLAIMER\.md|LICENSE|NOTICE|TRADEMARKS\.md|\.gitignore)$')
[ -z "$bad" ] || { echo "only commands, manifests and docs belong here; found:"; echo "$bad"; fail=1; }
python3 -c "
import json
p=json.load(open('.claude-plugin/plugin.json')); m=json.load(open('.claude-plugin/marketplace.json'))
e=m['plugins'][0]; assert e['source']=='./' and e['version']==p['version']==m['metadata']['version'], 'versions or source disagree'
" || fail=1
[ $fail = 0 ] && echo "plugin OK: $(ls commands | wc -l | tr -d ' ') commands, connector only"
exit $fail
