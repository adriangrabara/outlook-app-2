#!/bin/bash

# Email Composer AI - Installation Script
# This script helps you set up the Outlook add-in quickly

echo "================================================"
echo "  Email Composer AI - Installation Script"
echo "================================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check if Node.js is installed
echo -e "${BLUE}Checking prerequisites...${NC}"
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js is not installed${NC}"
    echo "Please install Node.js from https://nodejs.org/"
    echo "Then run this script again."
    exit 1
else
    echo -e "${GREEN}✓ Node.js is installed${NC}"
    node --version
fi

echo ""
echo -e "${BLUE}Installing dependencies...${NC}"
npm install

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Dependencies installed successfully${NC}"
else
    echo -e "${RED}❌ Failed to install dependencies${NC}"
    exit 1
fi

echo ""
echo "================================================"
echo -e "${YELLOW}⚠️  IMPORTANT: Configuration Required${NC}"
echo "================================================"
echo ""
echo "Before you can use the add-in, you need to:"
echo ""
echo "1. Get your Anthropic API key from:"
echo "   https://console.anthropic.com/"
echo ""
echo "2. Choose your deployment method:"
echo ""
echo "   Option A: Testing Locally"
echo "   -------------------------"
echo "   - Edit 'index.html'"
echo "   - Add your API key to the fetch headers"
echo "   - Update 'manifest.xml' URLs to http://localhost:3000"
echo "   - Run: npm start"
echo ""
echo "   Option B: Production Deployment"
echo "   --------------------------------"
echo "   - Set up backend proxy (see DEPLOYMENT.md)"
echo "   - Deploy frontend to Netlify/Vercel"
echo "   - Update 'manifest.xml' with your URLs"
echo "   - Never expose API key in frontend!"
echo ""
echo "3. Generate a unique GUID for your add-in:"
echo "   https://www.guidgenerator.com/"
echo "   Update the <Id> in manifest.xml"
echo ""
echo "4. Load the add-in in Outlook:"
echo "   - Outlook Desktop: File → Get Add-ins → My add-ins → Add from File"
echo "   - Outlook Web: Settings → Add-ins → Add from file"
echo ""
echo "================================================"
echo ""

read -p "Have you configured your API key? (y/n) " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo ""
    echo -e "${GREEN}Great! You can now start the development server:${NC}"
    echo ""
    echo "  npm start"
    echo ""
    echo "The server will run on http://localhost:3000"
    echo ""
    echo "For detailed instructions, see:"
    echo "  - QUICKSTART.md (quick setup)"
    echo "  - README.md (full documentation)"
    echo "  - DEPLOYMENT.md (production deployment)"
    echo "  - TROUBLESHOOTING.md (common issues)"
    echo ""
else
    echo ""
    echo -e "${YELLOW}Please configure your API key first.${NC}"
    echo "See QUICKSTART.md for detailed instructions."
    echo ""
fi

echo "================================================"
echo -e "${GREEN}Installation script completed!${NC}"
echo "================================================"
