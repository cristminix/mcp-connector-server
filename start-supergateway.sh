#!/bin/bash
# Start Medusa Docs MCP Server via supergateway
# Uses streamableHttp transport to avoid SSE reconnect issue:
# "Already connected to a transport" (supergateway issue #112)
#
# Client should connect to: http://localhost:7000/mcp
# (instead of /sse endpoint used by SSE transport)

# npx -y supergateway \
#   --port 7001 \
#   --outputTransport streamableHttp \
#   --stdio "node /mnt/data/userdata/projects/medusa-docs-mcp-server/dist/index.js"



# npx -y supergateway \
#   --port 7000 \
#   --outputTransport streamableHttp \
#   --stdio "npx -y @modelcontextprotocol/server-filesystem /mnt/data/userdata/projects/medusa-docs-mcp-server"


# ~/go/bin/mcp-gateway-go \
#   --port 7000 \
#   --baseUrl http://127.0.0.1:7000  \
#   --oauth2Bearer "sk-1234" \
#   --messagePath "/mcp" \
#   --command "npx -y @modelcontextprotocol/server-filesystem /mnt/data/userdata/projects/medusa-docs-mcp-server"
