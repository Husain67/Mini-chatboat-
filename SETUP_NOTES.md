# OpenClaw Setup Notes

## Installation
- System packages updated.
- Node.js (v22.22.0) and npm installed via `install.sh`.
- OpenClaw CLI (v2026.2.15) installed globally via `npm install -g openclaw@latest`.
- Gateway daemon running.

## Configuration
- Onboarding Mode: QuickStart.
- Auth Provider: OpenRouter (API Key configured).
- Default Model: `arcee-ai/trinity-large-preview:free`.
- Identity:
  - User Name: `bania`.
  - Bot Name: `hasan`.
  - Emoji: `🌸`.
  - Alias: `fuuny`.
- Skills: `clawdhub` installed globally via npm.

## Telegram Integration
- Channel `telegram` added.
- **Status:** Failed (401 Unauthorized). The provided token `8188281542:AAGDLtNrXyzCUM7A4Bnk7MoyENK63kBFoPs` was rejected by Telegram API.
- **Action Required:** Update the token using `openclaw channels add --channel telegram --token <NEW_TOKEN>`.

## Usage
- Start Gateway: `openclaw gateway`
- Check Status: `openclaw status`
- Dashboard: `http://127.0.0.1:18789/`
