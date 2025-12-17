# 🌐 Deployment Guide

Complete guide for deploying your Outlook Email Composer AI add-in to production.

## 🎯 Overview

You need to deploy:
1. **Frontend** (HTML, JS, CSS files)
2. **Backend** (API proxy server) - RECOMMENDED for security
3. **Assets** (Icons)

---

## Option 1: Netlify + Railway (Recommended)

### Frontend on Netlify (Free)

**Advantages:**
- Free hosting
- Automatic HTTPS
- CDN distribution
- Easy deployment

**Steps:**

1. **Sign up at netlify.com**

2. **Deploy via Drag & Drop:**
   - Drag your project folder onto Netlify dashboard
   - Wait for deployment
   - Note your URL: `https://your-app.netlify.app`

3. **Or deploy via Git:**
   ```bash
   # Install Netlify CLI
   npm install -g netlify-cli
   
   # Login
   netlify login
   
   # Deploy
   netlify deploy --prod
   ```

4. **Configure environment:**
   - Go to Site settings → Environment variables
   - Add any needed variables

### Backend on Railway (Free tier)

**Steps:**

1. **Sign up at railway.app**

2. **Create new project:**
   - Click "New Project"
   - Select "Deploy from GitHub repo" or "Empty Project"

3. **Deploy backend:**
   ```bash
   # In your project folder
   # Copy backend files
   cp backend-proxy-example.js server.js
   cp backend-package.json package.json
   
   # Initialize git if needed
   git init
   git add .
   git commit -m "Initial commit"
   
   # Push to GitHub and connect to Railway
   ```

4. **Set environment variables in Railway:**
   - `ANTHROPIC_API_KEY`: Your Claude API key
   - `FRONTEND_URL`: Your Netlify URL
   - `PORT`: Will be set automatically by Railway

5. **Note your backend URL:**
   - Example: `https://your-app.up.railway.app`

---

## Option 2: Vercel (Frontend + Serverless Functions)

**Advantages:**
- Frontend and backend in one place
- Serverless functions (no separate backend needed)
- Free tier generous

**Steps:**

1. **Install Vercel CLI:**
   ```bash
   npm install -g vercel
   ```

2. **Create API endpoint:**
   
   Create `api/generate-email.js`:
   ```javascript
   export default async function handler(req, res) {
     if (req.method !== 'POST') {
       return res.status(405).json({ error: 'Method not allowed' });
     }

     try {
       const response = await fetch('https://api.anthropic.com/v1/messages', {
         method: 'POST',
         headers: {
           'Content-Type': 'application/json',
           'x-api-key': process.env.ANTHROPIC_API_KEY,
           'anthropic-version': '2023-06-01'
         },
         body: JSON.stringify(req.body)
       });

       const data = await response.json();
       res.status(200).json(data);
     } catch (error) {
       res.status(500).json({ error: error.message });
     }
   }
   ```

3. **Deploy:**
   ```bash
   vercel
   # Follow prompts
   ```

4. **Set environment variable:**
   ```bash
   vercel env add ANTHROPIC_API_KEY
   # Enter your API key when prompted
   ```

5. **Update index.html:**
   Change fetch URL to: `/api/generate-email`

---

## Option 3: GitHub Pages + Separate Backend

### Frontend on GitHub Pages (Free)

1. **Create GitHub repository**

2. **Push your code:**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/yourusername/repo-name.git
   git push -u origin main
   ```

3. **Enable GitHub Pages:**
   - Go to repository Settings
   - Pages section
   - Source: Deploy from main branch
   - Your URL: `https://yourusername.github.io/repo-name/`

### Backend on Heroku

1. **Install Heroku CLI**

2. **Deploy:**
   ```bash
   # In backend folder
   heroku create your-app-name
   heroku config:set ANTHROPIC_API_KEY=your_key_here
   git push heroku main
   ```

---

## Option 4: Azure Static Web Apps (Microsoft)

**Best for organizations already using Microsoft 365**

1. **Install Azure CLI**

2. **Create Static Web App:**
   ```bash
   az staticwebapp create \
     --name EmailComposerAI \
     --resource-group YourResourceGroup \
     --source ./outlook-email-assistant \
     --location "East US" \
     --branch main
   ```

3. **Add API:**
   - Azure Functions for backend
   - Store API key in Azure Key Vault

---

## 📋 Post-Deployment Checklist

### 1. Update Manifest
```xml
<!-- Replace all URLs in manifest.xml -->
<SourceLocation DefaultValue="https://YOUR-DEPLOYED-URL.com/index.html"/>
<bt:Url id="Taskpane.Url" DefaultValue="https://YOUR-DEPLOYED-URL.com/index.html"/>
<bt:Url id="Commands.Url" DefaultValue="https://YOUR-DEPLOYED-URL.com/commands.html"/>
```

### 2. Update Frontend
In `index.html`, update API endpoint:
```javascript
// Change from:
const response = await fetch("https://api.anthropic.com/v1/messages", {

// To:
const response = await fetch("https://your-backend.com/api/generate-email", {
```

### 3. Create Icons

Create PNG icons in these sizes:
- 16x16 pixels
- 32x32 pixels
- 64x64 pixels
- 80x80 pixels
- 128x128 pixels

Upload to `assets/` folder and update manifest URLs.

### 4. Test Deployment

```bash
# Test frontend
curl https://your-frontend.com/index.html

# Test backend
curl -X POST https://your-backend.com/api/generate-email \
  -H "Content-Type: application/json" \
  -d '{
    "model": "claude-sonnet-4-20250514",
    "max_tokens": 100,
    "messages": [{"role": "user", "content": "test"}],
    "system": "You are helpful"
  }'
```

### 5. Configure CORS

Ensure backend allows requests from frontend:
```javascript
app.use(cors({
  origin: 'https://your-frontend.com',
  methods: ['POST'],
  credentials: true
}));
```

### 6. Enable HTTPS

Both frontend and backend MUST use HTTPS for Outlook add-ins.

---

## 🔒 Security Best Practices

1. **Never commit API keys**
   - Use `.gitignore`
   - Store in environment variables

2. **Use HTTPS everywhere**
   - Frontend: HTTPS required
   - Backend: HTTPS required

3. **Implement rate limiting**
   ```javascript
   const rateLimit = require('express-rate-limit');
   
   const limiter = rateLimit({
     windowMs: 15 * 60 * 1000, // 15 minutes
     max: 100 // limit each IP to 100 requests per windowMs
   });
   
   app.use('/api/', limiter);
   ```

4. **Validate inputs**
   ```javascript
   if (!req.body.messages || !Array.isArray(req.body.messages)) {
     return res.status(400).json({ error: 'Invalid input' });
   }
   ```

5. **Set up monitoring**
   - Use services like Sentry for error tracking
   - Monitor API usage and costs

---

## 📊 Cost Estimates

### Free Tier Options:
- **Netlify**: 100GB bandwidth/month
- **Vercel**: 100GB bandwidth/month
- **Railway**: $5 credit/month (500 hours)
- **GitHub Pages**: 100GB bandwidth/month

### Paid Tiers (if needed):
- **Netlify Pro**: $19/month
- **Vercel Pro**: $20/month
- **Railway**: Pay per usage (~$5-20/month)

### Anthropic API:
- Claude Sonnet: ~$3 per million input tokens
- Typical email generation: ~$0.001 per request
- 1000 emails ≈ $1

---

## 🧪 Testing Your Deployment

1. **Frontend test:**
   - Open URL in browser
   - Check console for errors
   - Verify UI loads correctly

2. **Backend test:**
   - Use Postman or curl
   - Verify API responds
   - Check error handling

3. **Integration test:**
   - Load add-in in Outlook
   - Generate test email
   - Verify insertion works

4. **Cross-platform test:**
   - Outlook Desktop (Windows)
   - Outlook Desktop (Mac)
   - Outlook Web
   - Mobile (if supported)

---

## 🚀 Going Further

### Custom Domain
```bash
# Netlify
netlify domains:add yourdomain.com

# Vercel
vercel domains add yourdomain.com
```

### SSL Certificate
Most platforms provide free SSL via Let's Encrypt automatically.

### CDN Configuration
Enable CDN features in your hosting platform for better performance globally.

---

## 📞 Support Resources

- **Netlify**: https://docs.netlify.com/
- **Vercel**: https://vercel.com/docs
- **Railway**: https://docs.railway.app/
- **Azure**: https://docs.microsoft.com/azure/
- **Heroku**: https://devcenter.heroku.com/

---

## ✅ Final Verification

Before announcing to users:

- [ ] All URLs use HTTPS
- [ ] API key is secure (not in code)
- [ ] Manifest validated
- [ ] Icons uploaded and working
- [ ] Tested on multiple platforms
- [ ] Error handling works
- [ ] Rate limiting configured
- [ ] Monitoring set up
- [ ] Backup plan exists
- [ ] Documentation updated

🎉 You're ready to go live!
