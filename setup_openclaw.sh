#!/bin/bash
set -e

# Check for required environment variables
if [ -z "$OPENROUTER_API_KEY" ]; then
  echo "Error: OPENROUTER_API_KEY is not set."
  exit 1
fi

if [ -z "$TELEGRAM_BOT_TOKEN" ]; then
  echo "Error: TELEGRAM_BOT_TOKEN is not set."
  exit 1
fi

# Update system
echo "Updating system..."
sudo apt update && sudo apt upgrade -y

# Install dependencies
echo "Installing expect..."
sudo apt install -y expect curl

# Generate expect script
cat <<EOF > install_openclaw.exp
#!/usr/bin/expect -f

set timeout -1
spawn bash -c "curl -fsSL https://openclaw.ai/install.sh | bash -s -- --no-gum"

expect "inherently risky"
send "yes\r"

expect "Onboarding mode"
send "QuickStart\r"

expect "auth provider"
send "open router\r"

expect "auth method"
send "api key\r"

expect "Select channel"
send "telegram\r"

expect "Enter Open Router API key"
send "$OPENROUTER_API_KEY\r"

expect "Default model"
send "arcee-ai/trinity-large-preview:free\r"

expect "Telegram bot token"
send "$TELEGRAM_BOT_TOKEN\r"

expect "Configure skills now"
send "yes\r"

expect "Show Homebrew"
send "yes\r"

expect "Preferred node manager"
send "npm\r"

expect "Install missing skill dependencies"
send "clawdhub\r"

expect "Set GOOGLE PLACES API KEY for goplaces"
send "no\r"

expect "Set GOOGLE PLACES API KEY for local-places"
send "no\r"

expect "Set GEMINI API KEY for nano-banana-pro"
send "no\r"

expect "Set OPERAI API KEY for openai-image-gen"
send "no\r"

expect "Set OPENAI API KEY for openai-whisper-api"
send "no\r"

expect "Set ELEVEKLABS API KEY for say"
send "no\r"

expect "Enable hooks"
send "skip for now\r"

expect "How do you want to hatch your bot"
send "Hatch in TUI\r"

expect "Who am I"
send "bania\r"

expect "Who are you"
send "hasan\r"

expect "Who are you"
send "fuuny\r"

expect "Pick me an emoji"
send "🌸\r"

sleep 5
exit
EOF

chmod +x install_openclaw.exp

# Run installation
echo "Running installation..."
./install_openclaw.exp

# Clean up expect script
rm install_openclaw.exp

# Post-install configuration
echo "Configuring OpenClaw..."

# Ensure config directory exists (usually created by installer)
mkdir -p ~/.openclaw/workspace

# Set default model via config command
openclaw config set agents.defaults.model.primary "arcee-ai/trinity-large-preview:free"

# Enable Telegram
openclaw config set channels.telegram.enabled true

# Add Telegram channel with token
openclaw channels add --channel telegram --token "$TELEGRAM_BOT_TOKEN" || echo "Warning: Failed to add Telegram channel. Ensure daemon is running or retry manually."

# Install clawdhub skill via npm if missing
npm install -g clawdhub || echo "Warning: Failed to install clawdhub via npm."
openclaw skills add clawdhub || echo "Warning: Failed to register clawdhub skill."

# Update Identity Files
echo "Updating Identity Files..."

cat <<USER_MD > ~/.openclaw/workspace/USER.md
# USER.md - About Your Human

_Learn about the person you're helping. Update this as you go._

- **Name:** bania
- **What to call them:** bania
- **Pronouns:** _(optional)_
- **Timezone:**
- **Notes:**

## Context

_(What do they care about? What projects are they working on? What annoys them? What makes them laugh? Build this over time.)_

---

The more you know, the better you can help. But remember — you're learning about a person, not building a dossier. Respect the difference.
USER_MD

cat <<IDENTITY_MD > ~/.openclaw/workspace/IDENTITY.md
# IDENTITY.md - Who Am I?

_Fill this in during your first conversation. Make it yours._

- **Name:** hasan
- **Alias:** fuuny
- **Creature:** AI
- **Vibe:** Helpful, creative
- **Emoji:** 🌸
- **Avatar:**

---

This isn't just metadata. It's the start of figuring out who you are.

Notes:

- Save this file at the workspace root as \`IDENTITY.md\`.
- For avatars, use a workspace-relative path like \`avatars/openclaw.png\`.
IDENTITY_MD

echo "OpenClaw setup complete."
echo "Please start the daemon with: openclaw daemon start"
echo "To pair Telegram (after valid token setup): openclaw pairing approve telegram <CODE>"
