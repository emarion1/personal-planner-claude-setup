#!/bin/bash
# Personal Planner Installation Script for Claude CLI
# Based on Gage Krumbach's personal planner methodology

set -e

echo "🚀 Installing Personal Planner for Claude CLI..."
echo "Based on Gage Krumbach's methodology"
echo

# Create directory structure
echo "📁 Creating directory structure..."
mkdir -p ~/personal-planner/{daily-logs,focus-areas,templates,scripts}

# Copy templates
echo "📋 Setting up templates..."
cp templates/* ~/personal-planner/templates/

# Copy enhanced functions
echo "⚙️ Installing enhanced functions..."
cp scripts/enhanced-functions.sh ~/personal-planner/scripts/

# Make scripts executable
chmod +x ~/personal-planner/scripts/enhanced-functions.sh

# Add to shell configuration
echo "🔧 Adding shell functions..."
if [[ "$SHELL" == *"zsh"* ]]; then
    SHELL_CONFIG="$HOME/.zshrc"
elif [[ "$SHELL" == *"bash"* ]]; then
    SHELL_CONFIG="$HOME/.bashrc"
else
    SHELL_CONFIG="$HOME/.profile"
fi

# Check if already installed
if ! grep -q "Personal Planner Functions" "$SHELL_CONFIG"; then
    cat >> "$SHELL_CONFIG" << 'EOF'

# Personal Planner Functions with MCP
export PERSONAL_PLANNER_DIR="$HOME/personal-planner"
source ~/personal-planner/scripts/enhanced-functions.sh

# Quick aliases for enhanced functions
alias dup='daily-update-enhanced'
alias sbr='smart-briefing'
alias psearch='smart-search'
alias panalyze='analyze-project'
alias pswitch='switch-context'
alias wreview='weekly-analysis'
alias poptimize='optimize-focus-areas'
alias pplan='plan-strategy'
alias psolve='solve-problem'
alias pdecide='make-decision'

# Basic functions
daily-update() {
    cd "$PERSONAL_PLANNER_DIR"
    claude "Process this daily update and save to daily-logs/$(date +%Y-%m-%d).md: $*"
}

daily-briefing() {
    cd "$PERSONAL_PLANNER_DIR"
    claude "Generate morning briefing for $(date +%Y-%m-%d) from recent logs"
}
EOF

    echo "✅ Shell functions added to $SHELL_CONFIG"
    echo "⚠️  Please run: source $SHELL_CONFIG"
else
    echo "ℹ️  Shell functions already installed"
fi

echo
echo "📚 Next steps:"
echo "1. Install MCP servers: npm install -g @modelcontextprotocol/server-filesystem @modelcontextprotocol/server-memory @modelcontextprotocol/server-sequential-thinking"
echo "2. Configure Claude CLI MCP integration (see docs/mcp-setup.md)"
echo "3. Run: daily-update 'Your first daily log entry'"
echo "4. Run: daily-briefing"
echo
echo "🎉 Installation complete! Happy planning!"