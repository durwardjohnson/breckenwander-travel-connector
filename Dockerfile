# Introspection bridge (for registries that run a container to verify a server).
#
# The BreckenWander MCP server runs HOSTED and KEYLESS at
# https://mcp.breckenwander.com/mcp (Streamable HTTP). This repository is the
# public source/config for that connector; the server itself is operated as a
# service.
#
# Some directories (e.g. Glama's server checks) verify a server by building and
# running a container, then speaking MCP to it over stdio. This image runs
# `mcp-remote`, which bridges the hosted endpoint to a local stdio MCP server —
# so introspection (initialize / tools/list) reaches the live hosted server and
# returns its real tools. No API key is needed; the server is keyless.
FROM node:20-slim
RUN npm install -g mcp-remote@0.1.38
ENTRYPOINT ["mcp-remote", "https://mcp.breckenwander.com/mcp"]
