# Mini-chatboat

## OpenClaw Setup

This project uses OpenClaw (Moltbot) for AI agent capabilities.

### Prerequisites

- Linux environment
- `curl` and `sudo` access
- Telegram Bot Token
- OpenRouter API Key

### Installation

To install and configure OpenClaw, run the provided setup script with your API keys:

```bash
export OPENROUTER_API_KEY="your_openrouter_key"
export TELEGRAM_BOT_TOKEN="your_telegram_bot_token"
./setup_openclaw.sh
```

### Configuration

The setup script configures OpenClaw with:
- **Model:** `arcee-ai/trinity-large-preview:free`
- **Identity:** User: `bania`, Agent: `hasan` (Alias: `fuuny`, Emoji: 🌸)
- **Channel:** Telegram (needs valid token)
- **Skills:** `clawdhub` installed via npm

### Usage

Start the OpenClaw daemon:

```bash
openclaw daemon start
```

Approve Telegram pairing (after valid token setup):

```bash
openclaw pairing approve telegram <CODE>
```
