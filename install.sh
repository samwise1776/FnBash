#!/usr/bin/env bash

set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.local/bin"

if ! command -v ruby >/dev/null 2>&1; then
    echo "Error: Ruby is not installed."
    exit 1
fi

if [[ ! -f "$DIR/src/fnbash.rb" ]]; then
    echo "Error: src/fnbash.rb not found."
    exit 1
fi

mkdir -p "$DEST"

{
    echo '#!/usr/bin/env ruby'
    sed '1{/^#!/d;}' "$DIR/src/fnbash.rb"
} > "$DEST/fnbash"

chmod +x "$DEST/fnbash"

echo "FnBash installed successfully!"

if [[ ":$PATH:" != *":$DEST:"* ]]; then
    echo 'Add to ~/.bashrc:'
    echo 'export PATH="$HOME/.local/bin:$PATH"'
fi