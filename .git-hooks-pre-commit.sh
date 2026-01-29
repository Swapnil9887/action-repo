#!/bin/bash
# Pre-commit hook to prevent committing GitHub secrets
# Copy to .git/hooks/pre-commit and make executable: chmod +x .git/hooks/pre-commit

set -e

echo "Running pre-commit checks..."

# List of forbidden files/patterns
FORBIDDEN_PATTERNS=(
    "\.env"
    "\.env\.local"
    "\.secrets"
    "secrets/"
)

# Check staged files
STAGED_FILES=$(git diff --cached --name-only)

for pattern in "${FORBIDDEN_PATTERNS[@]}"; do
    if echo "$STAGED_FILES" | grep -E "$pattern" > /dev/null; then
        echo "❌ BLOCKED: Attempting to commit sensitive file matching pattern: $pattern"
        echo "   Please add this file to .gitignore"
        exit 1
    fi
done

echo "✅ Pre-commit checks passed"
exit 0
