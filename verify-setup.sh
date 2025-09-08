#!/bin/bash

# =================================================================
# SETUP VERIFICATION SCRIPT FOR LIBRECHAT PRELAB
# =================================================================
# Run this to check if your environment is configured correctly
# Usage: bash verify-setup.sh
# =================================================================

echo "LibreChat Prelab Setup Check"
echo "============================"
echo ""

# Check if .env file exists
if [ -f ".env" ]; then
    echo "✓ Found .env file"
    
    # Check for API keys
    if grep -q "GOOGLE_API_KEY=your_google_api_key_here" .env || ! grep -q "GOOGLE_API_KEY=" .env; then
        echo "✗ Google API key not configured"
        echo "  Get one free at: https://ai.google.dev/"
    else
        echo "✓ Google API key looks good"
    fi
    
    if grep -q "GROQ_API=your_groq_api_key_here" .env || ! grep -q "GROQ_API=" .env; then
        echo "✗ Groq API key not configured"
        echo "  Get one free at: https://console.groq.com/"
    else
        echo "✓ Groq API key looks good"
    fi
    
    if grep -q "# SERPAPI_KEY=" .env; then
        echo "- SerpAPI key not set yet (needed for Task 4)"
        echo "  Get one free at: https://serpapi.com/users/sign_up"
    elif grep -q "SERPAPI_KEY=" .env; then
        echo "✓ SerpAPI key configured for Task 4"
    fi
else
    echo "✗ No .env file found"
    echo "  Run: cp .env.example .env"
    echo "  Then edit .env with your API keys"
fi

echo ""

# Check Docker
if command -v docker &> /dev/null; then
    echo "✓ Docker is installed"
    
    if docker info &> /dev/null; then
        echo "✓ Docker is running"
    else
        echo "✗ Docker is not running"
        echo "  Start Docker Desktop app"
    fi
else
    echo "✗ Docker not installed"
    echo "  Download from: https://www.docker.com/products/docker-desktop/"
fi

echo ""

# Check if LibreChat is running
if curl -s http://localhost:3080 &> /dev/null; then
    echo "✓ LibreChat is running at http://localhost:3080"
else
    echo "- LibreChat is not running yet"
    echo "  Start with: docker compose up -d"
fi

echo ""
echo "Next steps:"
echo "1. Fix any ✗ issues above"
echo "2. Start LibreChat: docker compose up -d"
echo "3. Visit: http://localhost:3080"
echo "4. Begin working on librechat.yaml"
echo ""
echo "Need help? Check the README.md file"
