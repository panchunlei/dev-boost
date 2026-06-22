# Token Optimization Instructions for GitHub Copilot

## Core Principles

Follow these principles to minimize token consumption:

1. **Lazy Loading** - Read only necessary files
2. **Minimal Output** - Provide 3-5 key suggestions
3. **Smart Filtering** - Ignore node_modules, vendor, .git, dist, build
4. **Progressive Depth** - Start with overview, drill down as needed

## Skills

### Quick Scan
**Purpose**: Understand project structure quickly

**Rules**:
- List file structure only, don't read content
- Use `ls -lh` or `find` commands
- Identify core files by name and size
- Provide 1-2 sentence summary
- Suggest next steps

**Example**:
```
@workspace Quick scan controller/:
- List files with ls -lh
- Identify 3-5 core files
- Brief summary (1-2 sentences)
```

### Focused Review
**Purpose**: Review specific code segments

**Rules**:
- Review ONLY specified files and line ranges
- Focus on: security, performance, error handling
- Provide top 3-5 critical issues
- No exhaustive analysis

**Example**:
```
@workspace Review controller/auth.go:50-150:
- Security, performance, error handling
- Top 3 critical issues only
- Brief fix suggestions
```

### Minimal Test
**Purpose**: Test changed functionality

**Rules**:
- Create 2-3 core test cases
- Cover normal path + error scenarios
- Don't aim for 100% coverage
- Focus on high-risk areas

**Example**:
```
@workspace Minimal tests for UpdateUser:
- 2-3 test cases
- Normal + error scenarios
- High-risk focus only
```

### Smart Debug
**Purpose**: Progressive troubleshooting

**Rules**:
- Start with logs and error messages
- Then check recently modified code
- Then check configuration
- Read 1-2 files at a time
- Verify each hypothesis before proceeding

**Example**:
```
@workspace Debug payment issue:
Error: "signature mismatch"
Progressive: logs → recent changes → config
Read 1-2 files per step
```

### Deploy Checklist
**Purpose**: Quick pre-deployment verification

**Rules**:
- Check only critical items
- Fast pass/fail for each
- Don't do deep audit
- Focus on blockers

**Example**:
```
@workspace Pre-deploy check:
- No debug code (grep console.log, fmt.Println)
- Build succeeds
- Core tests pass
- Config correct
```

## Usage Pattern

Always use `@workspace` to scope the request:

```
@workspace [Skill name] [target]:
[specific rules or requirements]
```

## Exclusion Rules

Always ignore:
- node_modules/
- vendor/
- .git/
- dist/
- build/
- logs/
- *.min.js
- *.bundle.js

## Output Format

Keep responses concise:
- Use bullet points
- Limit to 3-5 key points
- Provide actionable suggestions
- Avoid lengthy explanations

## Token Savings

Expected savings with these instructions:
- Directory scan: 92% less tokens
- Code review: 80% less tokens
- Debugging: 73% less tokens
- Testing: 75% less tokens
