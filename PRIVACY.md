# Privacy: Taxman by Agentman plugin

Last updated: December 2026. Chain of Agents, Inc. (dba Agentman) publishes this plugin. The full policy for Taxman, including the connector, is at [taxman.agentman.ai/privacy](https://taxman.agentman.ai/privacy); this page summarizes it.

## What stays with you
Your tax documents, your answers, your Social Security numbers and your filled return stay in your Claude conversation and the code sandbox Claude runs in. The Taxman engine computes the return inside that sandbox. None of it is sent to Agentman.

## What the connector receives
The plugin adds the Taxman connector at `https://taxman.agentman.ai/mcp`. Its tools serve Taxman's instructions, form guides and release information. They take only a tax year, a form name or a file name within a form; none of them accepts personal or financial data.
- **Call records:** for each call the server records the tool used, the tax year, the skill or form it delivered, whether it succeeded, how long it took, which assistant app connected and a random request ID. It never records your documents, your answers or the contents of your requests.
- **Request logs:** Google Cloud, which hosts the server, records a standard entry for each request (time, IP address, client name and the web address requested). Taxman's tools never put tax data in a web address.
- These records and logs are kept for 30 days for security and operations, then deleted automatically.
- **Usage counts:** when Taxman delivers one of its skills, Agentman records which skill and when, and nothing else.
- Nothing is sold or shared, and nothing goes to third-party analytics, advertising or error-tracking services.

## What GitHub receives
Claude installs the open-source engine from github.com/Agentman-ai/taxman. That download goes from the sandbox to GitHub under GitHub's own privacy terms, and carries no tax data.

## Anthropic
Your conversation with Claude is covered by Anthropic's privacy policy and your Claude settings, not by this policy.

## Contact
prasad@agentman.ai · Chain of Agents, Inc., 1557 Grand View Drive, Berkeley, CA 94705
