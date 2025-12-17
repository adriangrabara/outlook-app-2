# Email Composer AI - Outlook Add-in

Transform your thoughts into perfectly crafted emails directly in Outlook using AI.

## 🎯 Features

- ✍️ **Smart Email Generation**: Turn bullet points into polished emails
- 🎨 **6 Tone Options**: Concise, Warm, Formal, Casual, Persuasive, Apologetic
- 📧 **Context-Aware**: Optionally include the email you're replying to
- ⚡ **Instant Integration**: Insert generated email directly into Outlook
- 📋 **One-Click Copy**: Easy clipboard functionality
- 🎨 **Beautiful UI**: Professional design with smooth animations

## 📋 Prerequisites

1. **Outlook Desktop** (Windows or Mac) or **Outlook on the web**
2. **Web hosting** for your add-in files (or local server for testing)
3. **Anthropic API access** (Claude API)

## 🚀 Installation Guide

### Option 1: Local Testing (Recommended for Development)

#### Step 1: Set Up the Files

1. Download all files to a folder on your computer
2. Open `index.html` and replace `YOUR_API_KEY_HERE` with your actual Anthropic API key
   - Get your API key from: https://console.anthropic.com/

#### Step 2: Start Local Server

```bash
# Install dependencies
npm install

# Start the server
npm start
```

This will start a local server at `http://localhost:3000`

#### Step 3: Update Manifest URLs

Edit `manifest.xml` and replace all instances of `https://your-domain.com` with:
```
http://localhost:3000
```

#### Step 4: Sideload in Outlook

**For Outlook Desktop (Windows):**

1. Open Outlook
2. Click **File** → **Get Add-ins**
3. Click **My add-ins** on the left
4. Under **Custom add-ins**, click **Add a custom add-in**
5. Click **Add from File...**
6. Browse to your `manifest.xml` file and select it
7. Click **Install**

**For Outlook Desktop (Mac):**

1. Open Outlook
2. Click **Get Add-ins** from the Home ribbon
3. Click **My add-ins**
4. Under **Custom Add-ins**, click **Add from file**
5. Select your `manifest.xml` file

**For Outlook on the Web:**

1. Go to https://outlook.office.com
2. Click the gear icon (Settings) → **View all Outlook settings**
3. Go to **Mail** → **Integrate** → **Add-ins**
4. Click **+ Add from file** under **Custom add-ins**
5. Upload your `manifest.xml` file

### Option 2: Production Deployment

#### Step 1: Choose a Hosting Provider

You can use any of these free options:
- **Netlify** (recommended)
- **Vercel**
- **GitHub Pages**
- **Azure Static Web Apps**

#### Step 2: Deploy Files

**Using Netlify (Easiest):**

1. Go to https://netlify.com and sign up
2. Drag and drop your folder into Netlify
3. Note your deployment URL (e.g., `https://your-app.netlify.app`)

**Using GitHub Pages:**

1. Create a GitHub repository
2. Push your files to the repository
3. Go to Settings → Pages
4. Enable GitHub Pages from the main branch
5. Note your URL (e.g., `https://yourusername.github.io/repo-name`)

#### Step 3: Update Manifest

Edit `manifest.xml` and replace all `https://your-domain.com` with your actual deployment URL.

#### Step 4: Update API Key

⚠️ **IMPORTANT SECURITY NOTE**: For production, you should:

1. **Never expose your API key in client-side code**
2. **Set up a backend proxy**:
   - Create a simple server (Node.js, Python, etc.)
   - Store your API key as an environment variable
   - Make API calls from your server instead

Example backend proxy setup (Node.js):

```javascript
// server.js
const express = require('express');
const axios = require('axios');
require('dotenv').config();

const app = express();
app.use(express.json());

app.post('/api/generate-email', async (req, res) => {
  try {
    const response = await axios.post(
      'https://api.anthropic.com/v1/messages',
      req.body,
      {
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': process.env.ANTHROPIC_API_KEY,
          'anthropic-version': '2023-06-01'
        }
      }
    );
    res.json(response.data);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

app.listen(3001, () => console.log('Server running on port 3001'));
```

Then update the fetch URL in `index.html`:
```javascript
const response = await fetch("https://your-backend.com/api/generate-email", {
  method: "POST",
  headers: {
    "Content-Type": "application/json",
  },
  body: JSON.stringify({
    model: "claude-sonnet-4-20250514",
    max_tokens: 1000,
    system: systemPrompt,
    messages: [{ role: "user", content: rawThoughts }],
  })
});
```

#### Step 5: Sideload the Add-in

Follow the same sideloading instructions as Option 1, but now your manifest will point to your production URLs.

## 🎨 Customization

### Changing Colors

Edit the styles in `index.html` to customize the color palette:

```javascript
// Find these gradient definitions and modify:
background: 'linear-gradient(135deg, #1e40af 0%, #3b82f6 50%, #60a5fa 100%)'
```

### Adding More Tones

In `index.html`, add more tone options to the `tones` array:

```javascript
const tones = [
  // ... existing tones
  { id: 'urgent', label: 'Urgent', icon: '🚨', description: 'Time-sensitive and direct' },
];
```

### Customizing Icons

The add-in requires icons in the `assets` folder:
- `icon-16.png` (16x16 pixels)
- `icon-32.png` (32x32 pixels)
- `icon-64.png` (64x64 pixels)
- `icon-80.png` (80x80 pixels)
- `icon-128.png` (128x128 pixels)

Create these icons and upload them with your files.

## 🔧 Troubleshooting

### Add-in doesn't appear in Outlook

1. Check that the manifest.xml file is valid
2. Verify all URLs in the manifest are accessible
3. Clear Outlook cache: Close Outlook, delete `%LocalAppData%\Microsoft\Office\16.0\Wef\` (Windows)
4. Try restarting Outlook

### API errors

1. Verify your API key is correct
2. Check your Anthropic account has credits
3. Look at browser console (F12) for error messages
4. Ensure CORS is properly configured on your server

### Add-in loads but shows blank screen

1. Check browser console for JavaScript errors
2. Verify all script CDN links are accessible
3. Ensure Office.js is loading properly

### Can't insert email into Outlook

1. Make sure you're in a compose window (not reading)
2. Check that the add-in has proper permissions in manifest
3. Try the "Copy" button instead

## 📝 Manifest Configuration

### Important IDs to Change

Before deployment, update these in `manifest.xml`:

1. **Add-in ID**: Generate a new GUID
   ```xml
   <Id>YOUR-UNIQUE-GUID-HERE</Id>
   ```
   Generate at: https://www.guidgenerator.com/

2. **Provider Name**: Your company/name
   ```xml
   <ProviderName>Your Company Name</ProviderName>
   ```

3. **URLs**: All `https://your-domain.com` references

## 🔒 Security Best Practices

1. **Never commit API keys to version control**
2. **Use environment variables** for sensitive data
3. **Implement backend proxy** for API calls in production
4. **Use HTTPS** for all production URLs
5. **Validate user input** before sending to API
6. **Implement rate limiting** on your backend

## 📚 Additional Resources

- [Office Add-ins Documentation](https://docs.microsoft.com/office/dev/add-ins/)
- [Outlook Add-ins Overview](https://docs.microsoft.com/office/dev/add-ins/outlook/)
- [Anthropic API Documentation](https://docs.anthropic.com/)
- [Manifest Schema Reference](https://docs.microsoft.com/office/dev/add-ins/reference/manifest/office-add-in-manifest)

## 🆘 Support

If you encounter issues:

1. Check the browser console (F12) for errors
2. Validate your manifest: `npm run validate`
3. Review Office Add-ins documentation
4. Check that your URLs are publicly accessible

## 📄 License

MIT License - Feel free to modify and distribute

## 🤝 Contributing

Contributions are welcome! Feel free to submit issues and pull requests.

---

**Note**: This is a custom add-in for personal/organizational use. To publish to the Microsoft AppSource marketplace, additional requirements apply.
