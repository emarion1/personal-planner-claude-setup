#!/bin/bash
# Enhanced Personal Planner Functions with MCP Integration

# Enhanced daily update with file system analysis
daily-update-enhanced() {
    local update_text="$*"
    local date=$(date +%Y-%m-%d)
    local time=$(date +%H:%M)

    cd "$PERSONAL_PLANNER_DIR"

    # Using Claude with MCP integration
    claude "
    Process this enhanced daily update with MCP capabilities:

    Date: $date
    Time: $time
    Update: $update_text

    Tasks:
    1. Use filesystem MCP to analyze recent file changes in the personal-planner directory
    2. Create or append to daily-logs/$date.md with structured format
    3. Extract key tasks, achievements, and blockers from the update
    4. Cross-reference with existing focus areas and update if relevant
    5. Use memory MCP to store key insights for future reference
    6. Identify patterns in file activity and work timing
    7. Suggest optimizations based on file change patterns

    Maintain consistent markdown formatting and add AI-generated insights.
    "
}

# Smart briefing with comprehensive analysis
smart-briefing() {
    local date=$(date +%Y-%m-%d)
    cd "$PERSONAL_PLANNER_DIR"

    claude "
    Generate an intelligent morning briefing using MCP capabilities:

    Date: $date

    Tasks:
    1. Use filesystem MCP to analyze recent file changes and activity patterns
    2. Use memory MCP to recall previous insights and patterns
    3. Review recent daily logs for incomplete tasks and patterns
    4. Analyze focus area progress and trends
    5. Identify potential productivity improvements
    6. Suggest optimal daily structure based on historical patterns

    Provide a comprehensive briefing with actionable insights and recommendations.
    "
}

# Project analysis with file monitoring
analyze-project() {
    local project_name="$1"
    cd "$PERSONAL_PLANNER_DIR"

    claude "
    Analyze project: '$project_name' using MCP capabilities:

    Tasks:
    1. Use filesystem MCP to search for project-related files and changes
    2. Review logs mentioning this project using memory MCP
    3. Check focus areas for project tracking
    4. Identify recent progress and file activity patterns
    5. Suggest next actions and potential blockers
    6. Recommend focus area updates if needed

    Provide detailed project status and recommendations.
    "
}

# Context switching with state management
switch-context() {
    local new_context="$1"
    cd "$PERSONAL_PLANNER_DIR"

    claude "
    Handle context switch to: '$new_context'

    Tasks:
    1. Use memory MCP to save current context state and progress
    2. Log context completion in today's daily log
    3. Use filesystem MCP to analyze workspace state
    4. Prepare new context environment based on focus areas
    5. Suggest optimal transition approach
    6. Update memory with context switch patterns

    Provide context switch summary and setup instructions.
    "
}

# Weekly analysis with comprehensive insights
weekly-analysis() {
    local week_start=$(date -d "monday" +%Y-%m-%d 2>/dev/null || date -v-monday +%Y-%m-%d)
    cd "$PERSONAL_PLANNER_DIR"

    claude "
    Generate weekly analysis for week starting $week_start:

    Tasks:
    1. Use filesystem MCP to analyze file activity patterns this week
    2. Use memory MCP to recall previous weekly insights
    3. Review all daily logs from this week
    4. Analyze focus area progress and patterns
    5. Identify productivity trends and optimization opportunities
    6. Compare with previous weeks using stored memory
    7. Generate actionable recommendations for next week

    Create comprehensive weekly review with trend analysis.
    "
}

# Smart search with context awareness
smart-search() {
    local query="$1"
    cd "$PERSONAL_PLANNER_DIR"

    claude "
    Search with context awareness: '$query'

    Tasks:
    1. Use filesystem MCP to search through all files
    2. Use memory MCP to recall related previous searches
    3. Provide relevant entries with full context
    4. Identify patterns and trends related to this topic
    5. Timeline of related activities
    6. Store search results in memory for future reference
    7. Suggest follow-up actions or related searches

    Provide comprehensive search results with insights.
    "
}

# Focus area optimization
optimize-focus-areas() {
    cd "$PERSONAL_PLANNER_DIR"

    claude "
    Optimize focus areas using MCP analysis:

    Tasks:
    1. Use filesystem MCP to analyze focus area file activity
    2. Use memory MCP to review focus area evolution
    3. Analyze daily log mentions of focus areas
    4. Identify underused or overloaded focus areas
    5. Suggest new focus areas based on recurring themes
    6. Recommend focus area consolidation or splitting
    7. Update memory with optimization insights

    Provide focus area optimization recommendations.
    "
}

# Strategic planning with sequential thinking
plan-strategy() {
    local goal="$1"
    cd "$PERSONAL_PLANNER_DIR"

    claude "
    Create strategic plan for: '$goal'

    Tasks:
    1. Use sequential-thinking MCP to break down the goal systematically
    2. Use memory MCP to recall relevant past experiences and patterns
    3. Use filesystem MCP to analyze current progress and resources
    4. Create step-by-step action plan with dependencies
    5. Identify potential obstacles and mitigation strategies
    6. Set measurable milestones and success criteria
    7. Recommend focus area updates to support this goal

    Provide comprehensive strategic plan with sequential thinking approach.
    "
}

# Problem solving with MCP assistance
solve-problem() {
    local problem="$1"
    cd "$PERSONAL_PLANNER_DIR"

    claude "
    Solve problem systematically: '$problem'

    Tasks:
    1. Use sequential-thinking MCP to analyze the problem step by step
    2. Use memory MCP to find similar past problems and solutions
    3. Use filesystem MCP to gather relevant context from logs
    4. Break down the problem into manageable components
    5. Generate multiple solution approaches
    6. Evaluate pros/cons of each approach
    7. Recommend implementation steps
    8. Update memory with problem-solving insights

    Provide systematic problem analysis and solution recommendations.
    "
}

# Decision making support
make-decision() {
    local decision="$1"
    cd "$PERSONAL_PLANNER_DIR"

    claude "
    Support decision making for: '$decision'

    Tasks:
    1. Use sequential-thinking MCP for structured decision analysis
    2. Use memory MCP to recall relevant past decisions and outcomes
    3. Use filesystem MCP to gather context from daily logs and focus areas
    4. List all available options with pros/cons
    5. Consider short-term and long-term implications
    6. Analyze alignment with current goals and focus areas
    7. Provide structured recommendation with reasoning

    Provide comprehensive decision analysis and recommendation.
    "
}