<!-- REVIEW BEFORE PUBLISHING: confirm the "What the connector receives" section matches what taxman.agentman.ai actually logs and how long it keeps it. -->
# Privacy: Taxman by Agentman plugin

Last updated: December 2026. Chain of Agents, Inc. (dba Agentman) publishes this plugin.

## What stays with you
Your tax documents, your answers, your Social Security numbers and your filled return stay in your Claude conversation and the code sandbox Claude runs in. The Taxman engine computes the return inside that sandbox. None of it is sent to Agentman.

## What the connector receives
The plugin adds the Taxman connector at `https://taxman.agentman.ai/mcp`. Its tools serve Taxman's instructions, form guides and release information. They take only a tax year and a form name; none of them accepts personal or financial data. Our server sees those requests and standard connection data (such as IP address and time) to operate and secure the service.

## What GitHub receives
Claude installs the open-source engine from github.com/Agentman-ai/taxman. That download goes from the sandbox to GitHub under GitHub's own privacy terms.

## Anthropic
Your conversation with Claude is covered by Anthropic's privacy policy and your Claude settings, not by this policy.

## Contact
prasad@agentman.ai · Chain of Agents, Inc., 1557 Grand View Drive, Berkeley, CA 94705
