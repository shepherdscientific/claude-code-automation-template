# Claude Code Automation Template

> **Transform your development workflow with AI-powered automation**

A production-ready template for implementing agentic AI development workflows in any codebase using Claude Code. Features 8 specialized AI agents, spec-driven development, and persistent AI memory.

[![Use this template](https://img.shields.io/badge/Use%20this%20template-2ea44f?style=for-the-badge)](../../generate)
[![License: SSPL](https://img.shields.io/badge/License-SSPL-blue.svg)](LICENSE)
[![AI Agents](https://img.shields.io/badge/AI%20Agents-8-purple)](.claude/commands)

---

## ✨ What You Get

### 🤖 8 Specialized AI Agents

Pre-configured slash commands that orchestrate your entire development workflow:

| Command | Purpose | When to Use |
|---------|---------|-------------|
| `/context-prime` | Analyze and understand codebase | First time in project, or when lost |
| `/plan-draft` | Create detailed feature spec | Starting a new feature |
| `/coder` | Implement a specification | Spec is marked "Planned" |
| `/unit-test-designer` | Write comprehensive tests | Code complete, needs tests |
| `/tester` | Validate implementation | Tests written, ready to validate |
| `/spec-queue-manager` | Maintain queue health | Weekly check-ins |
| `/master-orchestrator` | **Autonomous multi-spec execution** | Run development on autopilot |
| `/template-adapt` | Customize template for your project | After copying template to new project |
| `/mcp-scan` | **Discover and recommend MCP servers** | Setup phase, or when adding new tools |

### 📚 Persistent AI Memory

Three living documentation files that AI agents read and update:

- **`third-party-apis.md`** - External API integrations and usage
- **`custom-patterns.md`** - Project-specific code patterns
- **`implementation-notes.md`** - Technical decisions and gotchas

### 📋 Spec-Driven Development

Every feature starts with a detailed, executable specification:

```
User: "Add user authentication"
  ↓
/plan-draft → Creates specs/001-user-authentication.md
  ↓
/coder → Implements per spec
  ↓
/unit-test-designer → Writes tests
  ↓
/tester → Validates
  ↓
Done ✅
```

Or run it all autonomously:

```
/master-orchestrator
```

The Master Orchestrator will work through your entire spec queue, making intelligent decisions about priorities, test failures, and when to move forward vs fix issues.

---

## 🚀 Quick Start

### Option 1: Use as GitHub Template (Recommended)

1. **Click "Use this template"** at the top of this page
2. **Clone your new repo**:
   ```bash
   git clone https://github.com/YOUR_USERNAME/YOUR_PROJECT_NAME.git
   cd YOUR_PROJECT_NAME
   ```
3. **Run the setup script** (optional but recommended):
   ```bash
   chmod +x setup-template.sh
   ./setup-template.sh
   ```
4. **Or manually customize**:
   - Update `.claude/claude_code_rules.md` with your tech stack
   - Populate `ai-docs/` with your project patterns
   - Run `/template-adapt` in Claude Code for AI-assisted customization

### Option 2: Copy to Existing Project

```bash
# From your existing project directory
cd /path/to/your/project

# Copy template files (adjust path to where you cloned this template)
cp -r /path/to/claude-code-automation-template/.claude .
cp -r /path/to/claude-code-automation-template/ai-docs .
cp -r /path/to/claude-code-automation-template/specs .
cp /path/to/claude-code-automation-template/AI-WORKFLOW-QUICKSTART.md .

# Run customization helper in Claude Code
/template-adapt
```

### Option 3: Using GitHub CLI

```bash
# Create a new project from this template
gh repo create my-awesome-project --template YOUR_USERNAME/claude-code-automation-template --public

# Clone and customize
cd my-awesome-project
./setup-template.sh
```

---

## 🎯 Key Benefits

- **✅ Consistency** - AI agents follow your documented patterns
- **✅ Quality** - Every feature includes comprehensive tests
- **✅ Traceability** - Track all work through the spec queue
- **✅ Onboarding** - New AI agents (or humans) run `/context-prime` to understand everything
- **✅ Automation** - `/master-orchestrator` can work through your entire backlog autonomously
- **✅ Enhanced Capabilities** - `/mcp-scan` discovers MCP servers to connect Claude to your databases, APIs, and tools

---

## 🔌 MCP Integration (New!)

**Supercharge Claude with Model Context Protocol servers**

The template now includes an MCP scanner that discovers and recommends servers for your stack:

```bash
# Analyze your project
/mcp-scan

# Get recommendations like:
✓ PostgreSQL detected → Install @modelcontextprotocol/server-postgres
✓ GitHub repo found → Install @modelcontextprotocol/server-github
✓ Docker detected → Install mcp-server-docker
```

**What are MCP servers?**
- Connect Claude to databases, APIs, file systems, and cloud services
- Thousands of community servers available
- Your data stays local and secure

**Get started**: See [MCP-SETUP-GUIDE.md](./MCP-SETUP-GUIDE.md) for complete setup instructions.

---

## 📖 Documentation

- **[TEMPLATE-README.md](./TEMPLATE-README.md)** - Comprehensive template documentation
- **[SETUP.md](./SETUP.md)** - Detailed setup and customization guide
- **[AI-WORKFLOW-QUICKSTART.md](./AI-WORKFLOW-QUICKSTART.md)** - User workflow guide
- **[AUTOMATION-GUIDE.md](./AUTOMATION-GUIDE.md)** - Deep dive on automation levels and trade-offs
- **[MCP-SETUP-GUIDE.md](./MCP-SETUP-GUIDE.md)** - Complete MCP server setup guide (**New!**)
- **[README-TEMPLATE-SECTION.md](./README-TEMPLATE-SECTION.md)** - Section to add to your project's README

---

## 🏗️ What Gets Created

```
your-project/
├── .claude/
│   ├── claude_code_rules.md              # 👈 CUSTOMIZE THIS
│   ├── settings.local.json.template      # 👈 COPY & CONFIGURE
│   └── commands/
│       ├── context-prime.md              # Codebase analyzer
│       ├── plan-draft.md                 # Spec creator
│       ├── coder.md                      # Implementation agent
│       ├── unit-test-designer.md         # Test writer
│       ├── tester.md                     # Validator
│       ├── spec-queue-manager.md         # Queue manager
│       ├── master-orchestrator.md        # Autonomous executor
│       ├── template-adapt.md             # Setup helper
│       └── mcp-scan.md                   # MCP server discovery
├── ai-docs/
│   ├── third-party-apis.md               # 👈 POPULATE THIS
│   ├── custom-patterns.md                # 👈 POPULATE THIS
│   └── implementation-notes.md           # 👈 POPULATE THIS
├── specs/
│   ├── README.md                         # Auto-updated spec queue
│   └── template.md                       # Spec structure
├── setup-template.sh                     # Setup automation script
├── MCP-SETUP-GUIDE.md                    # MCP server setup guide
└── AUTOMATION-GUIDE.md                   # Automation configuration guide
```

---

## 💡 Usage Example

### Typical Workflow

```bash
# First time setup
/context-prime

# Create a feature spec
/plan-draft
# → "I need user authentication with JWT"
# → Creates specs/001-user-authentication.md

# Implement the spec
/coder
# → Reads specs/001-*.md, implements code

# Write tests
/unit-test-designer
# → Writes comprehensive tests

# Validate
/tester
# → Runs tests, marks spec "Done" ✅

# Or run it all autonomously
/master-orchestrator
# → Works through entire spec queue autonomously
```

### Autonomous Development Mode

The Master Orchestrator can run your entire development workflow autonomously:

```bash
/master-orchestrator
```

It will:
- 🔍 Analyze the spec queue
- 📝 Implement the highest priority spec
- 🧪 Run tests and quality checks
- ✅ Mark specs complete or needs-fix
- 🔄 Loop until all specs done or safety limits reached
- 📊 Log all decisions for human review

See [AUTOMATION-GUIDE.md](./AUTOMATION-GUIDE.md) for setup, safety settings, and best practices.

---

## ⚙️ Customization Required

This is a **template**, not a turnkey solution. You must customize:

1. **`.claude/claude_code_rules.md`** - Your tech stack, patterns, conventions
2. **`ai-docs/custom-patterns.md`** - Your project's code patterns (examples included)
3. **`ai-docs/third-party-apis.md`** - Your external API integrations (examples included)
4. **`.claude/commands/context-prime.md`** - Adjust paths if your project structure differs

The provided examples (React/Redux/Express/MongoDB/Solana) serve as templates showing HOW to document your actual project.

---

## 🔒 Automation & Safety

Want to enable higher levels of automation? See [AUTOMATION-GUIDE.md](./AUTOMATION-GUIDE.md) for:

- **Permission levels** - From manual to fully autonomous
- **Settings configuration** - `settings.local.json` setup
- **Safety considerations** - What to auto-approve vs require confirmation
- **Master Orchestrator setup** - Running overnight without intervention

---

## 🎓 For Different Project Types

### Frontend-Only
- Remove backend references in `claude_code_rules.md`
- Focus on component architecture in `custom-patterns.md`

### Backend-Only
- Remove frontend references in `claude_code_rules.md`
- Focus on API design in `custom-patterns.md`

### Monorepo
- Update path references to include package names
- Document cross-package dependencies

### Non-JavaScript Projects
- Customize `claude_code_rules.md` with your language's conventions
- Update test commands in agent files

---

## 🤝 Contributing

Improvements welcome! Consider:

- **Share patterns** - Useful agent commands for specific frameworks
- **Create variants** - Specialized versions (Python, Go, Rust, etc.)
- **Document edge cases** - Help others avoid pitfalls

---

## 📜 License

This project is licensed under the **Server Side Public License v1.0 (SSPL-1.0)**.

### What This Means

- ✅ **Free to use, modify, and distribute** for personal and commercial purposes
- ✅ **Can be used in SaaS applications** with one important condition:
- ⚠️ **If you offer this as a hosted service**, you must open-source your entire service stack

The SSPL ensures that if cloud providers or companies monetize this template as a hosted service, they must contribute back to the community by open-sourcing their modifications and service infrastructure.

**For most users**: This license works like any other open-source license. Use it freely in your projects!

See [LICENSE](./LICENSE) for full details.

---

## 🙏 Credits

This template implements agentic AI development patterns for Claude Code.

Built with inspiration from [![IndyDevDan](https://img.shields.io/badge/IndyDevDan-%23FF0000.svg?logo=YouTube&logoColor=white)](https://www.youtube.com/@indydevdan)

---

## ⭐ Star This Repo

If this template helps your workflow, consider starring it to help others discover it!

---

**Ready to start?** Click "Use this template" above or see [SETUP.md](./SETUP.md) for detailed instructions.

**Questions?** Check out the [documentation](#-documentation) or open an issue.
