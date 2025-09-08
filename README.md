# LibreChat Customization Prelab

Build your own personalized AI learning environment using LibreChat. You'll work with Google Gemini and Groq models to create custom AI assistants, add web search capabilities, and design a custom interface.

## What You'll Build

- Custom AI models with your own names and personalities
- A personal AI assistant tailored to your academic needs  
- Custom branding and interface design
- Real-time web search integration
- Understanding of how AI configuration affects user experience

## Quick Start

### 1. Get Your Free API Keys

**Google AI Studio** (Required)
- Visit: https://ai.google.dev/
- Click "Get API key in Google AI Studio"
- Create project and generate key

**Groq Console** (Required)  
- Visit: https://console.groq.com/
- Sign up and generate API key
- Provides ultra-fast AI responses

**SerpAPI** (For Task 4)
- Visit: https://serpapi.com/users/sign_up
- Sign up (no credit card needed)
- 100 free searches per month

### 2. Setup Environment

```bash
# Clone repository
git clone <repository-url>
cd librechat-prelab

# Copy environment template and add your keys
cp .env.example .env
# Edit .env file with your actual API keys
```

### 3. Start LibreChat

```bash
# Start the application
docker compose up -d

# Verify setup
bash verify-setup.sh

# Visit your AI assistant
http://localhost:3080
```

## Tasks Overview

**Task 1: Model Selection Control** (45 min)
- Add custom names for AI models
- Configure both Google and Groq providers
- Control which models appear in interface

**Task 2: Personal AI Assistant** (60 min)  
- Create one custom AI assistant for your academic focus
- Configure personality, context window, creativity settings
- Complete "Teach Me Something New" activity

**Task 3: UI Customization** (45 min)
- Add custom welcome message and branding
- Configure interface features
- Personalize the user experience

**Task 4: Web Search Integration** (60 min)
- Enable real-time web search with MCP
- Configure SerpAPI for current information
- Test search capabilities

## Main Configuration Files

- `librechat.yaml` - Main configuration (where you'll do 90% of your work)
- `.env` - API keys and environment variables
- `docker-compose.yml` - Application setup (don't modify)

## Useful Commands

```bash
# Start LibreChat
docker compose up -d

# Restart after config changes
docker compose restart

# View logs for debugging
docker compose logs librechat

# Stop everything
docker compose down

# Reset database if needed
docker compose down -v
```

## Getting Help

- Check `verify-setup.sh` for configuration issues
- Look at the commented examples in `librechat.yaml`
- Review logs with `docker compose logs librechat`
- Make sure Docker Desktop is running
- Verify API keys are correct and have available quota

## File Structure

```
librechat-prelab/
├── librechat.yaml      # Main config file (modify this)
├── .env               # Your API keys (modify this)  
├── .env.example       # Template for environment variables
├── docker-compose.yml # Application setup
├── verify-setup.sh    # Setup verification script
├── README.md          # This file
└── data/             # Database files (auto-created)
```

## Troubleshooting

**LibreChat won't start:**
- Check that Docker Desktop is running
- Verify port 3080 is available: `lsof -i :3080`
- Check API keys in .env file

**Models not appearing:**
- Verify API keys are correct (no placeholder text)
- Check API quota on provider websites
- Restart container: `docker compose restart`

**Configuration changes not working:**
- Make sure you're editing `librechat.yaml` (not the example files)
- Check YAML syntax (use spaces, not tabs)
- Restart after changes: `docker compose restart`

**Web search not working:**
- Add SerpAPI key to .env file
- Make sure you're using Google models (not Groq)
- Check MCP initialization in logs

Ready to start? Open `librechat.yaml` and begin with Task 1!
