# Personal Planner for Claude CLI

**An AI-powered personal planning system adapted for Claude CLI**

Based on [Gage Krumbach's innovative personal planner methodology](https://github.com/Gkrumbach07/personal-planner), this implementation brings conversational AI-assisted productivity tracking to Claude CLI with enhanced MCP (Model Context Protocol) integration.

## 🙏 Attribution

This project is an adaptation of **Gage Krumbach's** original personal planner system. All credit for the core methodology, design principles, and innovative approach goes to Gage. This repository simply adapts his brilliant system to work with Claude CLI instead of Cursor.

**Original Work**: [github.com/Gkrumbach07/personal-planner](https://github.com/Gkrumbach07/personal-planner)

## ✨ Features

### Core Functionality (from Gage's original)
- **Conversational Logging**: Describe your work in natural language, AI organizes it
- **Daily Updates & Briefings**: Track progress and get morning overviews
- **Focus Areas**: Customizable tracking modules for different aspects of work
- **Pattern Recognition**: AI identifies trends and optimization opportunities

### Claude CLI Enhancements
- **MCP Integration**: File system monitoring, persistent memory, and structured thinking
- **Enhanced Shell Functions**: Streamlined commands with intelligent aliases
- **Strategic Planning**: Sequential thinking for complex problem solving
- **Smart Search**: Context-aware search across all your logs and focus areas

## 🚀 Quick Start

### 1. Install
```bash
git clone https://github.com/YOUR_USERNAME/personal-planner-claude-setup.git
cd personal-planner-claude-setup
chmod +x scripts/install.sh
./scripts/install.sh
```

### 2. Set up MCP Servers
```bash
npm install -g @modelcontextprotocol/server-filesystem @modelcontextprotocol/server-memory @modelcontextprotocol/server-sequential-thinking
```

See [docs/mcp-setup.md](docs/mcp-setup.md) for detailed MCP configuration.

### 3. Start Using
```bash
# Reload your shell
source ~/.zshrc  # or ~/.bashrc

# Log your first update
daily-update "Setting up my AI-powered personal planner system!"

# Get your morning briefing
daily-briefing
```

## 📋 Available Commands

### Basic Commands
```bash
daily-update "your update"     # Log daily work
daily-briefing                 # Morning productivity overview
```

### Enhanced MCP-Powered Commands
```bash
# Smart tracking
dup "update"                   # Enhanced daily update with file analysis
sbr                           # Smart briefing with insights

# Analysis & planning
psearch "query"               # Context-aware search
pplan "goal"                  # Strategic planning
psolve "problem"              # Systematic problem solving
pdecide "decision"            # Decision support

# Productivity optimization
panalyze "project"            # Project analysis
pswitch "context"             # Smart context switching
wreview                       # Weekly analysis
poptimize                     # Focus area optimization
```

## 🏗 Architecture

### Directory Structure
```
~/personal-planner/
├── daily-logs/          # Your daily entries (private)
├── focus-areas/         # Custom tracking modules
├── templates/           # Markdown templates
└── scripts/             # Enhanced shell functions
```

### MCP Integration
- **Filesystem MCP**: Monitors file changes and patterns
- **Memory MCP**: Stores insights across sessions
- **Sequential Thinking MCP**: Structured problem-solving

## 🔒 Privacy & Data

This system stores all data locally in markdown files. For personal use:
- Keep your daily logs in a **private repository**
- Use this public repository for setup and templates only
- See [Personal Data Management](#personal-data-management) below

## 📖 Core Principles (from Gage Krumbach)

1. **AI Augments, Not Replaces**: You describe, AI organizes
2. **Conversational Interface**: Natural language, not rigid forms
3. **Pattern Recognition**: AI learns your work patterns over time
4. **Modular & Extensible**: Customize for your specific needs
5. **Privacy-Focused**: Your data stays in local markdown files

## 🔧 Advanced Usage

### Focus Areas
Create custom tracking systems for different aspects of your work:
```bash
claude "Create a focus area for 'Deep Work Sessions' with time tracking and productivity metrics"
```

### Strategic Planning
Use sequential thinking for complex goals:
```bash
pplan "improve team collaboration and knowledge sharing"
psolve "managing technical debt while delivering features"
```

### Weekly Reviews
Generate comprehensive insights:
```bash
wreview  # Analyzes patterns, suggests optimizations
```

## 📊 Personal Data Management

### For Personal Use
1. **Private Repository**: Keep your actual daily logs and personal data in a separate private repository
2. **Public Templates**: Use this repository for setup, scripts, and templates
3. **Data Separation**: Never commit personal logs or sensitive information to public repos

### Example Setup
```bash
# Public setup (this repo)
git clone https://github.com/YOUR_USERNAME/personal-planner-claude-setup.git

# Private data (separate repo)
cd ~/personal-planner
git init
git remote add origin https://github.com/YOUR_USERNAME/personal-planner-data-private.git
```

## 🤝 Contributing

This project adapts Gage Krumbach's methodology. Contributions should focus on:
- Claude CLI integration improvements
- MCP server enhancements
- Documentation and setup automation
- Bug fixes and compatibility

**Please ensure all contributions maintain attribution to Gage Krumbach's original work.**

## 📄 License

MIT License - See [LICENSE](LICENSE) file

## 🙏 Acknowledgments

- **Gage Krumbach** - Original creator of the personal planner methodology
- **Anthropic** - For Claude CLI and MCP protocol
- **Community** - For MCP server development and contributions

## 🔗 Related Links

- [Original Personal Planner by Gage Krumbach](https://github.com/Gkrumbach07/personal-planner)
- [Claude CLI Documentation](https://docs.anthropic.com/en/docs/claude-code)
- [Model Context Protocol](https://docs.anthropic.com/en/docs/build-with-claude/computer-use)

---

*This adaptation brings Gage Krumbach's innovative personal planning methodology to Claude CLI users with enhanced MCP integration for even more powerful AI-assisted productivity tracking.*