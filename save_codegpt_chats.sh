#!/bin/bash

# Script to automatically save GitHub Copilot chat history to the repository
# This script copies Copilot chat data from VS Code's storage to your repo

# Configuration
COPILOT_CHATS="$HOME/Library/Application Support/Code/User/globalStorage/emptyWindowChatSessions"
COPILOT_STORAGE="$HOME/Library/Application Support/Code/User/globalStorage/github.copilot-chat"
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
DEST_DIR="$REPO_DIR/copilot-chats"
LOG_FILE="$REPO_DIR/copilot-sync.log"

# Function to log messages
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR/chat-sessions"
mkdir -p "$DEST_DIR/copilot-storage"

# Check if Copilot directories exist
if [ ! -d "$COPILOT_CHATS" ]; then
    log_message "ERROR: Copilot chat sessions directory not found at: $COPILOT_CHATS"
    exit 1
fi

# Copy chat history
log_message "Starting GitHub Copilot chat backup..."

# Copy chat sessions
if cp -R "$COPILOT_CHATS"/*.json "$DEST_DIR/chat-sessions/" 2>/dev/null; then
    CHAT_COUNT=$(ls -1 "$DEST_DIR/chat-sessions"/*.json 2>/dev/null | wc -l)
    log_message "✓ Successfully copied $CHAT_COUNT chat sessions to $DEST_DIR/chat-sessions"
else
    log_message "WARNING: No chat sessions found or failed to copy"
fi

# Copy copilot storage data (optional, contains embeddings)
if [ -d "$COPILOT_STORAGE" ]; then
    cp -R "$COPILOT_STORAGE"/* "$DEST_DIR/copilot-storage/" 2>/dev/null
    log_message "✓ Copied Copilot storage data"
fi

# Optional: Auto-commit the changes
cd "$REPO_DIR"
if [ -d ".git" ]; then
    git add copilot-chats/
    if git diff --staged --quiet; then
        log_message "No new changes to commit"
    else
        git commit -m "Auto-backup: GitHub Copilot chats $(date '+%Y-%m-%d %H:%M')"
        log_message "✓ Changes committed to git"
    fi
else
    log_message "Note: Not a git repository, skipping auto-commit"
fi

log_message "Backup complete!"
