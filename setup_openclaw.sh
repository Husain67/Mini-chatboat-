#!/bin/bash
# OpenClaw Setup Script for Chatmate
# Run this script to configure OpenClaw with the specified settings.

set -e

echo "Installing OpenClaw..."
if ! command -v openclaw &> /dev/null; then
    curl -fsSL https://openclaw.ai/install.sh | bash
else
    echo "OpenClaw already installed."
fi

echo "Onboarding..."
# Note: This resets existing config
openclaw onboard --non-interactive --reset --accept-risk --flow quickstart \
    --auth-choice openrouter-api-key \
    --openrouter-api-key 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 \
    --node-manager npm \
    --skip-channels --skip-skills --skip-ui

echo "Configuring Telegram..."
# Note: The provided token seems to be invalid (401 Unauthorized). Please update it.
openclaw channels add --channel telegram --token 8188281542:AAGDLtNrXyzCUM7A4Bnk7MoyENK63kBFoPs || true

echo "Configuring Model..."
openclaw models set openrouter/arcee-ai/trinity-large-preview:free

echo "Installing Skills..."
npm install -g clawdhub

echo "Configuring Agent Identity..."
# Default agent is 'main'
openclaw agents set-identity --agent main --name hasan --emoji 🌸

echo "Configuring User Name..."
mkdir -p ~/.openclaw/workspace
cat > ~/.openclaw/workspace/USER.md <<EOF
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
EOF

echo "Starting Daemon..."
openclaw daemon start > openclaw.log 2>&1 &

echo "Setup Complete! Check openclaw.log for details."
echo "Note: Telegram pairing failed due to invalid token."
