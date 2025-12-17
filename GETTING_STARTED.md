# 🚀 Getting Started - Email Composer AI for Outlook

Welcome! This guide will help you get your AI-powered email composer running in Outlook in just a few minutes.

## 📦 What's Included

Your package contains everything you need:

```
outlook-email-assistant/
├── 📄 index.html                    # Main application UI
├── 📄 manifest.xml                  # Outlook add-in configuration
├── 📄 commands.html                 # Office commands file
├── 📄 package.json                  # Dependencies
├── 📄 .gitignore                    # Git ignore rules
├── 📄 .env.example                  # Environment variables template
├── 🔧 backend-proxy-example.js     # Secure backend server
├── 📄 backend-package.json          # Backend dependencies
├── 📜 install.sh                    # Mac/Linux installation script
├── 📜 install.bat                   # Windows installation script
├── 📚 README.md                     # Full documentation
├── 🚀 QUICKSTART.md                 # Quick setup guide
├── 🌐 DEPLOYMENT.md                 # Production deployment guide
└── 🔧 TROUBLESHOOTING.md           # Problem solving guide
```

## ⚡ Quick Start (5 Minutes)

### Step 1: Install Node.js
If you don't have Node.js installed:
- Download from: https://nodejs.org/
- Choose LTS (Long Term Support) version
- Install with default settings

### Step 2: Run Installation Script

**On Windows:**
```bash
# Double-click install.bat
# OR run in Command Prompt:
install.bat
```

**On Mac/Linux:**
```bash
# In Terminal:
chmod +x install.sh
./install.sh
```

This will install all required dependencies.

### Step 3: Get Your API Key
1. Go to https://console.anthropic.com/
2. Sign up or log in
3. Navigate to API Keys
4. Create a new key
5. Copy your API key (starts with `sk-ant-`)

### Step 4: Configure for Testing

**Quick (Testing Only - Not Secure):**

1. Open `index.html` in a text editor
2. Find the fetch call to Anthropic API
3. Add these headers:
   ```javascript
   headers: {
     "Content-Type": "application/json",
     "x-api-key": "YOUR_API_KEY_HERE",  // Add this
     "anthropic-version": "2023-06-01"  // Add this
   },
   ```

4. Open `manifest.xml`
5. Replace all `https://your-domain.com` with `http://localhost:3000`
6. Generate a new GUID at https://www.guidgenerator.com/
7. Replace the `<Id>` value with your new GUID

### Step 5: Start the Server
```bash
npm start
```

You should see: "Starting up http-server on port 3000"

### Step 6: Load in Outlook

**Outlook Desktop (Windows):**
1. Open Outlook
2. Go to **File** → **Get Add-ins**
3. Click **My add-ins** (left side)
4. Under **Custom add-ins**, click **Add a custom add-in**
5. Click **Add from File...**
6. Browse to your `manifest.xml` file
7. Click **Install**
8. Accept the warning

**Outlook Desktop (Mac):**
1. Open Outlook
2. Click **Get Add-ins** in Home ribbon
3. Click **My add-ins**
4. Under **Custom Add-ins**, click **Add from file**
5. Select your `manifest.xml` file

**Outlook on the Web:**
1. Go to https://outlook.office.com
2. Click the **gear icon** (Settings)
3. Click **View all Outlook settings**
4. Go to **Mail** → **Integrate** → **Add-ins**
5. Click **+ Add from file** under Custom add-ins
6. Upload your `manifest.xml` file

### Step 7: Use the Add-in!
1. **Compose a new email** in Outlook
2. Look for **"Email Composer AI"** in the ribbon/toolbar
3. Click it to open the task pane
4. Type your thoughts
5. Choose a tone
6. Click **Generate Email**
7. Insert into your email! 🎉

## 🔒 For Production Use

**⚠️ IMPORTANT:** Never expose your API key in production!

### Recommended Setup:

1. **Deploy Backend:**
   - Use the `backend-proxy-example.js` file
   - Deploy to Railway, Render, or Heroku
   - Set `ANTHROPIC_API_KEY` as environment variable

2. **Deploy Frontend:**
   - Deploy to Netlify, Vercel, or GitHub Pages
   - Update `index.html` to call your backend
   - Update `manifest.xml` with your URLs

3. **See DEPLOYMENT.md for detailed instructions**

## 📚 Documentation

- **QUICKSTART.md** - Fastest way to get started
- **README.md** - Complete documentation
- **DEPLOYMENT.md** - Production deployment guide
- **TROUBLESHOOTING.md** - Common issues and solutions

## 🎯 Features

### 6 Tone Options:
- ⚡ **Concise** - Brief and to the point
- ☀️ **Warm** - Friendly and approachable
- 🎩 **Formal** - Professional and polished
- 😊 **Casual** - Relaxed and conversational
- 🎯 **Persuasive** - Compelling and convincing
- 🙏 **Apologetic** - Sincere and understanding

### Key Capabilities:
- 📝 Transform bullet points into full emails
- 📧 Include reply context for better responses
- 🎨 Beautiful, professional UI
- ⚡ Instant insertion into Outlook
- 📋 One-click copy to clipboard

## 💡 Tips for Best Results

1. **Be Clear:** The more specific your thoughts, the better the output
   - ❌ "meeting thing"
   - ✅ "Need to schedule Q4 planning meeting for next Tuesday"

2. **Use Context:** Include the email you're replying to for better responses

3. **Choose the Right Tone:**
   - **Formal** for executives, official communications
   - **Warm** for colleagues, known contacts
   - **Concise** when time is critical
   - **Persuasive** for sales, proposals
   - **Apologetic** for issues, delays

4. **Iterate:** Generate multiple versions and pick the best one

## 🔧 Common Issues

### Add-in not appearing?
- Restart Outlook completely
- Clear cache (see TROUBLESHOOTING.md)
- Verify manifest is valid

### API not working?
- Check your API key is correct
- Verify you have credits
- Look at browser console (F12)

### Can't insert into email?
- Make sure you're composing (not reading)
- Try the Copy button instead
- Check permissions in manifest

**Full troubleshooting guide in TROUBLESHOOTING.md**

## 🆘 Getting Help

1. **Check Documentation:**
   - README.md for full details
   - TROUBLESHOOTING.md for common issues
   - DEPLOYMENT.md for production setup

2. **Browser Console:**
   - Press F12 in Outlook Web or when testing
   - Check for error messages
   - Look at Network tab for failed requests

3. **Community Resources:**
   - Office Add-ins Documentation
   - Anthropic API Documentation
   - Stack Overflow (tag: office-js)

## 🎉 You're Ready!

You now have a powerful AI assistant integrated right into Outlook! 

### What's Next?

1. **Customize the design** - Edit styles in `index.html`
2. **Add more tones** - Extend the tones array
3. **Improve prompts** - Tune the system prompts
4. **Deploy to production** - Follow DEPLOYMENT.md
5. **Share with your team** - Deploy and distribute

## 📊 Cost Information

### Anthropic API Pricing:
- Claude Sonnet: ~$3 per million input tokens
- Typical email: ~200 tokens
- **Approximate cost: $0.001 per email** (less than a penny!)
- 1000 emails ≈ $1

### Hosting (if using free tiers):
- Netlify/Vercel/GitHub Pages: FREE
- Railway/Render backend: FREE tier available
- Total cost: **API usage only**

## 🔐 Security Reminders

- ✅ Never commit API keys to Git
- ✅ Use environment variables in production
- ✅ Deploy backend proxy for production
- ✅ Use HTTPS for all URLs
- ✅ Keep dependencies updated

## 📄 License

MIT License - Feel free to modify and distribute!

---

**Questions?** Check the documentation files or open an issue.

**Enjoying the add-in?** Share it with your team!

Happy emailing! ✉️✨
