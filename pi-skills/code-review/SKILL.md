---
name: code-review
description: Review code changes for bugs, security issues, performance problems, and style violations. Use when asked to review code or recent changes.
---

# Code Review

When reviewing code, follow this process:

## Step 1: Understand the Change

- Run `git diff` (or `git diff --staged` for staged changes) to see what changed.
- Read the modified files in full to understand the surrounding context, and any other related files (e.g. external imported functions) that are needed.
- **Always** read locally, do not read files over the internet.

## Step 2: Check for Issues

Review each changed file for:

**Correctness**
- Logic errors, off-by-one errors, race conditions
- Missing null/undefined checks at system boundaries
- Incorrect error handling (swallowed errors, wrong error types)

**Security**
- Hardcoded secrets or credentials
- Overly permissive file/network access

**Performance**
- N+1 queries, unnecessary loops, large allocations
- Missing indexes for new database queries
- Blocking operations in async code

**Maintainability**
- Unclear naming, overly complex logic
- Dead code, unused imports
- Missing types

## Step 3: Report

Format your review as:

1. **Summary:** One sentence on what the change does
2. **Issues:** Specific problems with file paths and line numbers
3. **Suggestions:** Optional improvements (clearly marked as optional)

Be direct.
Focus on blocking issues and suggestions, nitpicks are welcome as well but don't overindex them.
Don't ever add praise.


