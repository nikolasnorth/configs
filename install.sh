#!/usr/bin/env bash

set -euo pipefail

CONFIGS_DIR="$(cd "$(dirname "$0")" && pwd)"

next_backup_path() {
    local target="$1"
    local backup="${target}.backup"
    local suffix=1

    while [ -e "$backup" ] || [ -L "$backup" ]; do
        backup="${target}.backup.${suffix}"
        suffix=$((suffix + 1))
    done

    printf '%s\n' "$backup"
}

link_config() {
    local source="$1"
    local target="$2"
    local backup

    if [ ! -e "$source" ] && [ ! -L "$source" ]; then
        echo "Missing source: $source" >&2
        return 1
    fi

    mkdir -p "$(dirname "$target")"

    if [ -L "$target" ]; then
        if [ "$(readlink "$target")" = "$source" ]; then
            echo "Already linked: $target"
            return
        fi
        unlink "$target"
    elif [ -e "$target" ]; then
        backup="$(next_backup_path "$target")"
        mv "$target" "$backup"
        echo "Backed up: $target -> $backup"
    fi

    ln -s "$source" "$target"
    echo "Linked: $target -> $source"
}

echo "Linking configs from $CONFIGS_DIR"

link_config "$CONFIGS_DIR/nvim/init.lua" "$HOME/.config/nvim/init.lua"
link_config "$CONFIGS_DIR/git/.gitconfig" "$HOME/.config/git/config"
link_config "$CONFIGS_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_config "$CONFIGS_DIR/claude/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
link_config "$CONFIGS_DIR/claude/statusline.sh" "$HOME/.claude/statusline.sh"

echo "Done. Install applications and command-line dependencies separately."
