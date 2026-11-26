#!/usr/bin/env bash

set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.local/bin"

if ! command -v ruby >/dev/null 2>&1; then
    echo "Error: Ruby is not installed."
    exit 1
fi

install_script() {
    local source="$DIR/$1"
    local target="$DEST/$2"

    if [[ ! -f "$source" ]]; then
        echo "Error: $source not found."
        exit 1
    fi

    {
        echo '#!/usr/bin/env ruby'
        sed '1{/^#!/d;}' "$source"
    } > "$target"

    chmod +x "$target"
    echo "Installed $2"
}

mkdir -p "$DEST"

install_script "src/fnbash.rb" "fnbash"
install_script "src/lib/pkg.rb" "fnbashpkg"

echo "FnBash installed successfully!"

if [[ ":$PATH:" != *":$DEST:"* ]]; then
    echo 'Add to ~/.bashrc:'
    echo 'export PATH="$HOME/.local/bin:$PATH"'
fi