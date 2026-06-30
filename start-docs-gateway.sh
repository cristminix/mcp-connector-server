#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Killing any previous instances..."
pkill -f "./mcp-gateway" 2>/dev/null
pkill -f "./apiserver" 2>/dev/null
sleep 1

# Required by mcp-gateway binary
# mkdir -p assets/templates
# [ -f assets/templates/index.html ] || touch assets/templates/index.html

echo "Starting mcp-gateway on port 7000..."
./mcp-gateway -c configs/mcp-gateway-docs.yaml >> /tmp/mcp-gateway-docs.log 2>&1 &
MCP_PID=$!
echo "mcp-gateway PID: $MCP_PID"
sleep 2

echo "Starting apiserver..."
./apiserver -c configs/apiserver.yaml >> /tmp/apiserver-docs.log 2>&1 &
API_PID=$!
echo "apiserver PID: $API_PID"
sleep 4

echo ""
echo "Registering medusa-docs MCP server..."

 

 

echo "Register response: $REGISTER_RESP"
echo ""
echo "✓ MCP gateway running on http://localhost:7000/mcp"
echo "  Logs: tail -f /tmp/mcp-gateway-docs.log"
echo "Press Ctrl+C to stop"
wait $MCP_PID $API_PID
