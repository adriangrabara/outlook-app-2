# 🚀 Quick Start Guide - Email Composer AI for Outlook

Follow these steps to get your add-in running in **under 10 minutes**!

## ⚡ Fastest Way to Test (Local Development)

### Step 1: Install Node.js (if not already installed)
Download from: https://nodejs.org/ (use LTS version)

### Step 2: Set Up Project

```bash
# Navigate to the project folder
cd outlook-email-assistant

# Install dependencies
npm install
```

### Step 3: Configure API Key

**⚠️ For Testing Only** (not secure for production):

1. Open `index.html` in a text editor
2. Find the fetch request to `https://api.anthropic.com/v1/messages`
3. Add your API key to the headers:

```javascript
headers: {
  "Content-Type": "application/json",
  "x-api-key": "YOUR_API_KEY_HERE",  // Add this line
  "anthropic-version": "2023-06-01"  // Add this line
},
```

Get your API key from: https://console.anthropic.com/

### Step 4: Update Manifest

1. Open `manifest.xml`
2. Find and replace all instances of `https://your-domain.com` with `http://localhost:3000`
3. Change the ID to a unique GUID (generate at https://www.guidgenerator.com/)

### Step 5: Start Server

```bash
npm start
```

You should see: "Starting up http-server on port 3000"

### Step 6: Load in Outlook

**Windows:**
1. Open Outlook Desktop
2. Go to File → Get Add-ins
3. Click "My add-ins" → "Custom add-ins" → "Add from File"
4. Select your `manifest.xml` file
5. Click "Install"

**Mac:**
1. Open Outlook Desktop  
2. Click "Get Add-ins" button
3. Click "My add-ins" → "Add from file"
4. Select your `manifest.xml`

**Outlook Web:**
1. Go to https://outlook.office.com
2. Settings (gear icon) → View all Outlook settings
3. Mail → Integrate → Add-ins
4. "+ Add from file" under Custom add-ins
5. Upload `manifest.xml`

### Step 7: Use the Add-in

1. Compose a new email in Outlook
2. Look for "Email Composer AI" in the ribbon/toolbar
3. Click it to open the task pane
4. Start writing better emails! 🎉

---

## 🔒 For Production Deployment

**Never expose your API key in the frontend!** Follow these steps:

### Option A: Deploy Backend (Recommended)

1. **Deploy backend proxy to Railway/Render/Heroku:**
   ```bash
   # Set up backend
   cd outlook-email-assistant
   cp backend-package.json package.json
   cp .env.example .env
   # Edit .env and add your ANTHROPIC_API_KEY
   npm install
   npm start
   ```

2. **Deploy frontend to Netlify:**
   - Drag and drop project folder to netlify.com
   - Update `manifest.xml` with your Netlify URL
   - Update `index.html` fetch URL to point to your backend

### Option B: Use Netlify Functions (Serverless)

Create `netlify/functions/generate-email.js`:

```javascript
exports.handler = async (event) => {
  const response = await fetch('https://api.anthropic.com/v1/messages', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'x-api-key': process.env.ANTHROPIC_API_KEY,
      'anthropic-version': '2023-06-01'
    },
    body: event.body
  });
  
  return {
    statusCode: 200,
    body: JSON.stringify(await response.json())
  };
};
```

Then update fetch URL in `index.html` to: `/.netlify/functions/generate-email`

---

## 🆘 Common Issues

### "Add-in is not working"
- Restart Outlook completely
- Clear Outlook cache (delete `%LocalAppData%\Microsoft\Office\16.0\Wef\`)
- Check browser console (F12) for errors

### "Cannot connect to server"
- Verify localhost:3000 is running
- Check firewall isn't blocking port 3000
- Try accessing http://localhost:3000/index.html in browser

### "API errors"
- Verify API key is correct
- Check you have credits in your Anthropic account
- Look for error messages in browser console

### "Manifest validation failed"
- Run: `npm run validate`
- Check all URLs are correct
- Ensure ID is a valid GUID

---

## 📊 Deployment Checklist

Before going to production:

- [ ] Backend proxy deployed
- [ ] API key stored as environment variable
- [ ] Frontend deployed to https URL
- [ ] Manifest updated with production URLs
- [ ] Icons created and uploaded (16, 32, 64, 80, 128 px)
- [ ] Tested in Outlook Desktop and Web
- [ ] CORS configured correctly
- [ ] Error handling tested

---

## 🎓 Next Steps

1. **Customize the design** - Edit styles in `index.html`
2. **Add more tones** - Extend the tones array
3. **Improve prompts** - Modify system prompts for better results
4. **Add features** - Subject line generation, signature insertion, etc.

---

## 📞 Need Help?

- **Office Add-ins Docs**: https://docs.microsoft.com/office/dev/add-ins/
- **Anthropic API Docs**: https://docs.anthropic.com/
- **Community Support**: Stack Overflow (tag: office-js)

Happy emailing! ✉️
