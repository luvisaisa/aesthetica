---
applyTo: "**"
---

# Security Review Instructions

When reviewing any file for security concerns, apply these checks:

## Injection Prevention
- SQL: All queries use parameterized statements via SQLAlchemy bind params
- No string interpolation or f-strings in SQL queries
- Command injection: subprocess calls use list args, never `shell=True`
- Path traversal: user input never used directly in file paths without validation

Bad:
```python
db.execute(f"SELECT * FROM users WHERE id = {user_id}")
```

Good:
```python
db.execute(text("SELECT * FROM users WHERE id = :id"), {"id": user_id})
```

## Secrets and Credentials
- No hardcoded passwords, API keys, tokens, or connection strings
- Secrets loaded from environment variables or config files
- `.env` files excluded from git (check `.gitignore`)
- No secrets in log output or error messages

## Authentication and Authorization
- Auth checks on every protected endpoint
- Token validation before processing requests
- No privilege escalation paths (user accessing admin routes)

## Input Validation
- All external input validated via Pydantic models
- File uploads checked for type, size, content
- URL parameters sanitized before use

## Dependency Safety
- No `eval()`, `exec()`, or `__import__()` with user input
- Subprocess calls use absolute paths or validated commands
- No pickle/marshal deserialization of untrusted data

## Error Handling
- Exceptions don't leak stack traces to API responses
- Sensitive data (passwords, tokens) never in error messages
- Database errors caught and wrapped before returning to client
