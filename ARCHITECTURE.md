# 🏗️ Architecture Overview

Understanding how Email Composer AI works.

## 📐 System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                      Microsoft Outlook                      │
│  ┌────────────────────────────────────────────────────┐    │
│  │           Email Compose Window                      │    │
│  │  ┌──────────────────────────────────────────────┐  │    │
│  │  │                                               │  │    │
│  │  │   📧 Email Body                               │  │    │
│  │  │                                               │  │    │
│  │  │                                               │  │    │
│  │  └──────────────────────────────────────────────┘  │    │
│  │                                                     │    │
│  │  ┌──────────────────────────────────────────────┐  │    │
│  │  │   Email Composer AI (Task Pane)              │  │    │
│  │  │  ┌────────────────────────────────────────┐  │  │    │
│  │  │  │  Your Thoughts:                         │  │  │    │
│  │  │  │  [Text input area...]                   │  │  │    │
│  │  │  │                                          │  │  │    │
│  │  │  │  Choose Tone: [Formal] [Warm] [Casual]  │  │  │    │
│  │  │  │                                          │  │  │    │
│  │  │  │  [Generate Email] ⚡                     │  │  │    │
│  │  │  │                                          │  │  │    │
│  │  │  │  Generated Email:                        │  │  │    │
│  │  │  │  [Email preview...] [Insert] [Copy]     │  │  │    │
│  │  │  └────────────────────────────────────────┘  │  │    │
│  │  └──────────────────────────────────────────────┘  │    │
│  └────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
                              │
                              │ Office.js API
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                    Add-in Frontend                          │
│                  (index.html - React App)                   │
│                                                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐    │
│  │   UI Layer   │  │  State Mgmt  │  │ Office.js    │    │
│  │   (React)    │◄─┤   (Hooks)    │◄─┤  Integration │    │
│  └──────────────┘  └──────────────┘  └──────────────┘    │
│         │                   │                              │
│         └───────────────────┘                              │
│                     │                                       │
│                     │ HTTP Request                          │
│                     ▼                                       │
└─────────────────────────────────────────────────────────────┘
                      │
                      │ HTTPS
                      ▼
┌─────────────────────────────────────────────────────────────┐
│                Backend Proxy Server                         │
│             (Optional but Recommended)                      │
│                                                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐    │
│  │   API Route  │  │  Validation  │  │   Security   │    │
│  │  /generate   │─►│   & Rate     │─►│  API Key     │    │
│  │   -email     │  │   Limiting   │  │  Storage     │    │
│  └──────────────┘  └──────────────┘  └──────────────┘    │
│                            │                               │
│                            │ Secure Request                │
│                            ▼                               │
└─────────────────────────────────────────────────────────────┘
                             │
                             │ HTTPS + API Key
                             ▼
┌─────────────────────────────────────────────────────────────┐
│                   Anthropic Claude API                      │
│                   (api.anthropic.com)                       │
│                                                             │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  Claude Sonnet 4 - Language Model                    │  │
│  │  • Processes user input                              │  │
│  │  • Applies tone and style                            │  │
│  │  • Generates professional email                      │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

## 🔄 Data Flow

### User Interaction Flow:

```
1. User types thoughts
   │
   ▼
2. Selects tone (Formal, Warm, etc.)
   │
   ▼
3. Clicks "Generate Email"
   │
   ▼
4. Frontend sends request with:
   • User's raw thoughts
   • Selected tone
   • Context (optional reply email)
   │
   ▼
5. Backend (if used) validates and forwards
   │
   ▼
6. Claude API processes and generates email
   │
   ▼
7. Response sent back to frontend
   │
   ▼
8. Email displayed in UI
   │
   ▼
9. User clicks "Insert into Email"
   │
   ▼
10. Office.js API inserts into Outlook
```

## 🔐 Security Architecture

### Development (Testing):
```
┌──────────┐         ┌─────────────┐         ┌──────────────┐
│ Outlook  │◄───────►│  Frontend   │◄───────►│  Claude API  │
│          │         │ (localhost) │         │              │
└──────────┘         └─────────────┘         └──────────────┘
                            │
                            │ ⚠️ API Key in code
                            │ (Development only!)
```

### Production (Recommended):
```
┌──────────┐    ┌─────────────┐    ┌──────────┐    ┌──────────┐
│ Outlook  │◄──►│  Frontend   │◄──►│ Backend  │◄──►│ Claude   │
│          │    │  (CDN/Host) │    │  Proxy   │    │   API    │
└──────────┘    └─────────────┘    └──────────┘    └──────────┘
                                           │
                                           │ 🔒 API Key in ENV
                                           │ (Secure!)
```

## 🧩 Component Breakdown

### Frontend Components:

```
EmailAssistant (Main Component)
│
├── Header
│   ├── Logo
│   └── Title
│
├── InputSection
│   ├── ThoughtsTextarea
│   └── ReplyContextTextarea (Optional)
│
├── ToneSelector
│   ├── ToneCard (Concise)
│   ├── ToneCard (Warm)
│   ├── ToneCard (Formal)
│   ├── ToneCard (Casual)
│   ├── ToneCard (Persuasive)
│   └── ToneCard (Apologetic)
│
├── GenerateButton
│   └── LoadingIndicator
│
└── OutputSection
    ├── EmailPreview
    ├── InsertButton (Office.js)
    └── CopyButton
```

### State Management:

```javascript
State Variables:
├── rawThoughts         // User's input
├── replyingTo         // Context email
├── selectedTone       // Chosen tone
├── generatedEmail     // AI output
├── isGenerating       // Loading state
├── copied            // Copy feedback
├── showReplySection  // UI toggle
└── outlookReady      // Office.js status
```

## 📦 File Structure Explained

```
outlook-email-assistant/
│
├── manifest.xml              # Defines add-in metadata
│   ├── Add-in ID (GUID)
│   ├── Display name & description
│   ├── Icons and assets
│   ├── Permissions required
│   ├── Host requirements
│   └── URL endpoints
│
├── index.html               # Main application
│   ├── Office.js library
│   ├── React libraries
│   ├── Babel transpiler
│   ├── Component code
│   └── Styling
│
├── commands.html            # Office commands file
│   └── Command handlers
│
├── package.json             # Frontend dependencies
│   ├── http-server
│   └── office-addin-manifest
│
├── backend-proxy-example.js # Secure API proxy
│   ├── Express server
│   ├── CORS configuration
│   ├── API key management
│   └── Request validation
│
└── Documentation
    ├── README.md           # Full documentation
    ├── QUICKSTART.md      # Quick setup
    ├── DEPLOYMENT.md      # Production guide
    ├── TROUBLESHOOTING.md # Problem solving
    └── GETTING_STARTED.md # Beginner guide
```

## 🔄 API Request/Response

### Request Structure:
```json
{
  "model": "claude-sonnet-4-20250514",
  "max_tokens": 1000,
  "system": "You are an expert email writer...",
  "messages": [
    {
      "role": "user",
      "content": "Need to follow up about the meeting..."
    }
  ]
}
```

### Response Structure:
```json
{
  "id": "msg_123",
  "type": "message",
  "role": "assistant",
  "content": [
    {
      "type": "text",
      "text": "Dear [Name],\n\nI wanted to follow up..."
    }
  ],
  "model": "claude-sonnet-4-20250514",
  "stop_reason": "end_turn",
  "usage": {
    "input_tokens": 50,
    "output_tokens": 150
  }
}
```

## 🎨 UI/UX Flow

```
Landing State
   │
   ├─► User enters thoughts
   │      │
   │      ├─► Optional: Add reply context
   │      │
   │      └─► Select tone
   │             │
   │             └─► Click Generate
   │                    │
   │                    ├─► Loading State (Shimmer animation)
   │                    │
   │                    └─► Email Generated
   │                           │
   │                           ├─► Preview displayed
   │                           │
   │                           ├─► Copy to Clipboard
   │                           │      └─► Success feedback
   │                           │
   │                           └─► Insert into Outlook
   │                                  └─► Email updated
   │
   └─► Clear and start over
```

## 🚀 Deployment Architectures

### Option 1: Serverless (Vercel/Netlify)
```
User → CDN (Frontend) → Serverless Function → Claude API
       ↑
       └─── Edge caching for static assets
```

### Option 2: Traditional Server
```
User → Load Balancer → Web Server (Frontend) ┐
                                              ├→ App Server → Claude API
                       API Server (Backend) ─┘
```

### Option 3: Hybrid
```
User → CDN (Frontend) → Container (Backend) → Claude API
       ↑                      ↑
       └─ Static files        └─ Auto-scaling
```

## 📊 Performance Considerations

### Frontend Optimization:
- **Code splitting**: Lazy load components
- **Asset optimization**: Compress images, minify CSS/JS
- **Caching**: Service workers, browser cache
- **CDN**: Distribute static assets globally

### Backend Optimization:
- **Connection pooling**: Reuse HTTP connections
- **Rate limiting**: Prevent abuse
- **Caching**: Cache common responses
- **Monitoring**: Track API usage and errors

### API Optimization:
- **Token management**: Use appropriate max_tokens
- **Prompt optimization**: Clear, concise prompts
- **Error handling**: Graceful degradation
- **Retry logic**: Exponential backoff

## 🔍 Monitoring & Analytics

```
Frontend Metrics
├── User engagement
│   ├── Generated emails count
│   ├── Tone preferences
│   └── Success rate
│
├── Performance
│   ├── Load time
│   ├── API response time
│   └── Error rates
│
Backend Metrics
├── API usage
│   ├── Requests per day
│   ├── Token consumption
│   └── Cost tracking
│
└── System health
    ├── Server uptime
    ├── Response times
    └── Error logs
```

## 🔒 Security Layers

```
Layer 1: Transport Security
├── HTTPS everywhere
└── TLS 1.3

Layer 2: Authentication
├── API key in environment variables
└── No keys in frontend code

Layer 3: Authorization
├── Office.js permissions
└── CORS policies

Layer 4: Input Validation
├── Sanitize user input
└── Rate limiting

Layer 5: Monitoring
├── Error tracking
└── Audit logs
```

## 📈 Scalability

```
Small Team (< 50 users)
└── Static hosting + Serverless functions

Medium Team (50-500 users)
└── CDN + Container (single instance)

Large Team (500+ users)
└── CDN + Auto-scaling containers + Load balancer

Enterprise (1000+ users)
└── Multi-region CDN + Kubernetes + Database + Caching
```

---

## 🎯 Key Takeaways

1. **Modular Design**: Each component has a specific responsibility
2. **Security First**: API keys never in frontend (production)
3. **Scalable**: Can grow from personal use to enterprise
4. **User-Friendly**: Simple UI, complex logic hidden
5. **Reliable**: Error handling at every layer

Need more details on any component? Check the specific documentation files!
