# CodeGPT Chat Auto-Backup Setup

This repository includes an automatic backup system for CodeGPT chats.

## Files Created

1. **`save_codegpt_chats.sh`** - Shell script that backs up CodeGPT chats
2. **`com.user.codegpt.backup.plist`** - launchd configuration for automatic execution

## Installation

### Step 1: Test the script manually
```bash
./save_codegpt_chats.sh
```

### Step 2: Set up automatic execution (runs every hour)
```bash
# Copy the plist to LaunchAgents directory
cp com.user.codegpt.backup.plist ~/Library/LaunchAgents/

# Load the service
launchctl load ~/Library/LaunchAgents/com.user.codegpt.backup.plist

# Start the service immediately
launchctl start com.user.codegpt.backup
```

## Configuration

The script is configured to:
- Run every **3600 seconds (1 hour)** - edit `StartInterval` in the plist to change frequency
- Save chats to `./codegpt-chats/` directory
- Auto-commit changes to git (if in a git repository)
- Log activity to `codegpt-sync.log`

## Management Commands

```bash
# Check if service is running
launchctl list | grep codegpt

# View logs
tail -f codegpt-sync.log

# Stop the service
launchctl stop com.user.codegpt.backup

# Unload the service
launchctl unload ~/Library/LaunchAgents/com.user.codegpt.backup.plist

# Restart the service
launchctl unload ~/Library/LaunchAgents/com.user.codegpt.backup.plist
launchctl load ~/Library/LaunchAgents/com.user.codegpt.backup.plist
```

## Customization

### Change backup frequency
Edit `com.user.codegpt.backup.plist` and modify the `StartInterval` value:
- 1800 = 30 minutes
- 3600 = 1 hour (default)
- 7200 = 2 hours
- 86400 = 24 hours

### Disable auto-commit
Edit `save_codegpt_chats.sh` and comment out the git commit section.

## Troubleshooting

1. **Check launchd logs**: `cat launchd.log` and `cat launchd.error.log`
2. **Check script logs**: `cat codegpt-sync.log`
3. **Verify CodeGPT path**: Make sure CodeGPT data exists at:
   `~/Library/Application Support/Code/User/globalStorage/codegpt.codegpt/`
