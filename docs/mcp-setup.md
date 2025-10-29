# MCP Server Setup Guide

## Overview
Model Context Protocol (MCP) servers extend Claude CLI with additional capabilities like file system monitoring, persistent memory, and structured thinking.

## Required MCP Servers

### 1. Filesystem MCP Server
Provides file monitoring and analysis capabilities.

```bash
npm install -g @modelcontextprotocol/server-filesystem
```

### 2. Memory MCP Server
Enables persistent memory and pattern recognition across sessions.

```bash
npm install -g @modelcontextprotocol/server-memory
```

### 3. Sequential Thinking MCP Server
Adds structured problem-solving and strategic planning capabilities.

```bash
npm install -g @modelcontextprotocol/server-sequential-thinking
```

## Claude CLI Configuration

Create or update `~/.config/claude/claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": [
        "@modelcontextprotocol/server-filesystem",
        "/Users/YOUR_USERNAME/personal-planner"
      ]
    },
    "memory": {
      "command": "npx",
      "args": [
        "@modelcontextprotocol/server-memory"
      ]
    },
    "sequential-thinking": {
      "command": "npx",
      "args": [
        "@modelcontextprotocol/server-sequential-thinking"
      ]
    }
  }
}
```

**Important**: Replace `/Users/YOUR_USERNAME/` with your actual home directory path.

## Verification

After setup, restart Claude CLI and test with:

```bash
# Test basic functionality
daily-update "Testing MCP integration setup"

# Test enhanced functions
sbr  # Smart briefing
psearch "test"  # Smart search
```

## Troubleshooting

### MCP Server Not Found
- Ensure packages are installed globally with `-g` flag
- Verify `npx` is available in your PATH
- Check Claude CLI configuration file syntax

### Permission Issues
- Ensure filesystem MCP server has read/write access to personal-planner directory
- Check file permissions on configuration files

### Configuration Issues
- Verify JSON syntax in configuration file
- Ensure file paths are absolute, not relative
- Restart Claude CLI after configuration changes

## Optional: Google Workspace Integration

Currently, there is no official Google Workspace MCP server available. Monitor the MCP ecosystem for future releases:

- Check [MCP documentation](https://docs.anthropic.com/en/docs/build-with-claude/computer-use) for updates
- Search npm for `@modelcontextprotocol/server-google-workspace`
- Consider building custom Google API integration if needed