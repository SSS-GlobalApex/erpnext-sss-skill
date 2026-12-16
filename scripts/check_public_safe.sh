#!/usr/bin/env bash
# Fails when a file looks like it holds private business data or a secret.
# The private word list (buyer and supplier names) is NOT in this repository:
# pass it as BLOCKLIST="word1|word2" (a GitHub Actions secret) to add it.
set -u
cd "$(dirname "$0")/.."
PATTERN='(password|passwd|api[_-]?key|secret[_-]?key|token)[[:space:]]*[:=][[:space:]]*[^[:space:]<]{6,}|gh[pous]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|-----BEGIN [A-Z ]*PRIVATE KEY|\b[0-9]{9,18}\b|\b[A-Z]{4}0[A-Z0-9]{6}\b|\b[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z][0-9A-Z]Z[0-9A-Z]\b|[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[a-z]{2,}|(Rs\.?|INR|USD|EUR|₹|\$)[[:space:]]?[0-9]'
[ -n "${BLOCKLIST:-}" ] && PATTERN="$PATTERN|$BLOCKLIST"
HITS=$(grep -rnIiE "$PATTERN" --exclude-dir=.git --exclude=check_public_safe.sh . || true)
if [ -n "$HITS" ]; then
  echo "Possible private data. Remove it before you push:"; echo "$HITS"; exit 1
fi
echo "Public-safety check passed."
