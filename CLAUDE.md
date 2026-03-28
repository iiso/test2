# Claude Code Best Practices

## Project Overview
PHP-based web application. Legacy codebase using deprecated `mysql_*` functions.

## Workflow

### Explore → Plan → Implement → Commit
1. Use Plan Mode (`Shift+Tab`) to read files and understand structure before coding
2. Create a plan for multi-file changes before implementing
3. Run tests/linting after changes to verify
4. Commit with descriptive messages

### Context Management
- Run `/clear` between unrelated tasks
- Use subagents for codebase investigation to avoid filling main context
- After two failed corrections on same issue, `/clear` and write a better prompt

### Git Conventions
- Feature branch naming: `claude/<description>-<id>`
- Always `git push -u origin <branch>` when pushing
- Write descriptive commit messages explaining the "why"

## Code Style
- PHP: follow PSR-2 standard
- Avoid deprecated `mysql_*` functions — use PDO or MySQLi instead
- Sanitize ALL user inputs (especially `$_GET`, `$_POST`, `$_REQUEST`)
- Use prepared statements for all SQL queries

## Security Rules (IMPORTANT)
- NEVER use raw `$_GET`/`$_POST` values directly in SQL queries
- NEVER use `mysql_query()` with unsanitized input
- Always escape output with `htmlspecialchars()` before printing to HTML
- Validate and sanitize all external inputs at system boundaries

## Verification Checklist
After every change, verify:
- [ ] No SQL injection vulnerabilities
- [ ] No XSS vulnerabilities
- [ ] No raw user input in queries
- [ ] PHP syntax is valid (`php -l <file>`)

## Common Commands
```bash
php -l <file>       # Syntax check
php -S localhost:8000  # Local dev server
```

## CLAUDE.md Maintenance
- Keep this file concise — remove anything Claude can infer from code
- Add rules only when Claude repeatedly makes the same mistake
- Each line must answer: "Would removing this cause Claude to make mistakes?"
