#!/bin/bash

# PPTX Generator MCP Server - Installation Script
# This script installs the MCP server globally on your system

set -e  # Exit on error

echo "╔═══════════════════════════════════════════════════════════╗"
echo "║  📦 PPTX Generator MCP Server - Installation              ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Error: Node.js is not installed"
    echo "Please install Node.js from: https://nodejs.org/"
    exit 1
fi

# Check Node.js version
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "⚠️  Warning: Node.js version 18 or higher is recommended"
    echo "   Current version: $(node -v)"
fi

echo "✅ Node.js found: $(node -v)"
echo ""

# Install dependencies
echo "📥 Installing dependencies..."
npm install

if [ $? -ne 0 ]; then
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo "✅ Dependencies installed"
echo ""

# Install globally
echo "🌍 Installing globally..."
npm install -g .

if [ $? -ne 0 ]; then
    echo "❌ Failed to install globally"
    echo "   Try running with sudo: sudo ./install.sh"
    exit 1
fi

echo "✅ Installed globally as 'pptx-generator-mcp'"
echo ""

# Test installation
if command -v pptx-generator-mcp &> /dev/null; then
    echo "✅ Command 'pptx-generator-mcp' is available"
else
    echo "⚠️  Command not found. You may need to add npm global bin to PATH"
    echo "   Run: npm config get prefix"
    echo "   Add to PATH: export PATH=\$(npm config get prefix)/bin:\$PATH"
fi

echo ""
echo "╔═══════════════════════════════════════════════╗"
echo "║  ✅ Installation Complete!                     ║"
echo "╚═══════════════════════════════════════════════╝"
echo ""
echo "📋 Next Steps:"
echo ""
echo "1. Configure Claude Desktop:"
echo "   Edit: ~/Library/Application Support/Claude/claude_desktop_config.json"
echo ""
echo "2. Add this configuration:"
echo '   {
     "mcpServers": {
       "pptx-generator": {
         "command": "pptx-generator-mcp"
       }
     }
   }'
echo ""
echo "3. Restart Claude Desktop"
echo ""
echo "4. (Optional) Customize config.json:"
echo "   - Instructor name and rank"
echo "   - Institution details"
echo "   - Colors and fonts"
echo ""
echo "📖 See README.md for detailed documentation"
echo ""
