# GitHub Copilot Chat Backup System

Automatically backup your GitHub Copilot chat history to a git repository on macOS.

## 🌟 Features

- ✅ Automatic hourly backups of all Copilot chat sessions
- ✅ Git integration with auto-commits
- ✅ Preserves complete chat history as JSON files
- ✅ Activity logging for monitoring
- ✅ macOS launchd integration for background operation

## 📋 What Gets Backed Up

- All GitHub Copilot chat sessions (JSON format)
- Copilot storage data (command/setting embeddings)
- Complete conversation history with timestamps
- User and responder metadata

## 🚀 Quick Start

### 1. Clone this repository

```bash
git clone https://github.com/barrontang/copilot-chat-backup.git
cd copilot-chat-backup
```

### 2. Test the backup script

```bash
./save_codegpt_chats.sh
```

### 3. Enable automatic hourly backups

```bash
cp com.user.codegpt.backup.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/com.user.codegpt.backup.plist
launchctl start com.user.codegpt.backup
```

That's it! Your chats will now be backed up every hour automatically.

## 📁 Directory Structure

```
copilot-chat-backup/
├── copilot-chats/              # Backed up chat data
│   ├── chat-sessions/          # Individual chat JSON files
│   └── copilot-storage/        # Embeddings and storage data
├── save_codegpt_chats.sh       # Main backup script
├── com.user.codegpt.backup.plist  # launchd configuration
├── SETUP_INSTRUCTIONS.md       # Detailed setup guide
├── TEST_RESULTS.md            # Test verification report
└── README.md                  # This file
```

## 🔧 Configuration

### Change Backup Frequency

Edit `com.user.codegpt.backup.plist` and modify the `StartInterval` value:

- `1800` = 30 minutes
- `3600` = 1 hour (default)
- `7200` = 2 hours
- `86400` = 24 hours

Then reload the service:

```bash
launchctl unload ~/Library/LaunchAgents/com.user.codegpt.backup.plist
launchctl load ~/Library/LaunchAgents/com.user.codegpt.backup.plist
```

### Disable Auto-Commit

Edit `save_codegpt_chats.sh` and comment out the git commit section if you prefer manual commits.

## 📊 Management Commands

```bash
# Check if service is running
launchctl list | grep codegpt

# View backup logs
tail -f copilot-sync.log

# Stop the service
launchctl stop com.user.codegpt.backup

# Unload the service
launchctl unload ~/Library/LaunchAgents/com.user.codegpt.backup.plist

# Restart the service
launchctl unload ~/Library/LaunchAgents/com.user.codegpt.backup.plist
launchctl load ~/Library/LaunchAgents/com.user.codegpt.backup.plist
```

## 🐛 Troubleshooting

### Check if backups are working

```bash
# View logs
cat copilot-sync.log

# Check launchd logs
cat launchd.log
cat launchd.error.log

# List recent backups
ls -lt copilot-chats/chat-sessions/
```

### Verify Copilot data location

The script looks for chats at:
```
~/Library/Application Support/Code/User/globalStorage/emptyWindowChatSessions
```

If your VS Code installation is different, update the path in `save_codegpt_chats.sh`.

## 📝 Chat File Format

Chats are saved as JSON files with the following structure:

```json
{
  "version": 3,
  "requesterUsername": "your-username",
  "responderUsername": "GitHub Copilot",
  "sessionId": "unique-id",
  "requests": [...],
  "creationDate": 1768480891496,
  "lastMessageDate": 1768480891496
}
```

## 🔒 Privacy & Security

- Chat files contain your conversation history with Copilot
- By default, `.log` files are gitignored
- Consider adding `.gitignore` rules for sensitive data
- Optionally ignore large embedding files (see `.gitignore`)

## ✅ Tested On

- macOS (Sonoma and later)
- VS Code with GitHub Copilot extension
- Bash/Zsh shells

## 📄 License

MIT License - feel free to modify and use as needed.

## 🤝 Contributing

Issues and pull requests are welcome!

## 📞 Support

For issues or questions, please open an issue on GitHub.

---

**Note:** This tool is for personal backup purposes. Ensure you comply with GitHub Copilot's terms of service regarding data storage and usage.
