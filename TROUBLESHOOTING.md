# 🔧 Troubleshooting Guide

Common issues and their solutions for the Email Composer AI Outlook add-in.

---

## 🚫 Add-in Not Appearing in Outlook

### Issue: Can't find add-in after installation

**Solutions:**

1. **Restart Outlook completely**
   - Close ALL Outlook windows
   - End Outlook process in Task Manager (Windows) or Activity Monitor (Mac)
   - Reopen Outlook

2. **Clear Outlook cache** (Windows)
   ```
   Close Outlook
   Delete folder: %LocalAppData%\Microsoft\Office\16.0\Wef\
   Restart Outlook
   ```

3. **Clear Outlook cache** (Mac)
   ```
   Close Outlook
   Delete: ~/Library/Containers/com.microsoft.Outlook/Data/Library/Caches/
   Restart Outlook
   ```

4. **Verify manifest is loaded:**
   - Go to File → Options → Add-ins → Manage: COM Add-ins → Go
   - Check if your add-in is listed
   - If not, try reinstalling

5. **Check Outlook version:**
   - Outlook 2016 or later required
   - Update to latest version

---

## 🌐 Network/Connection Issues

### Issue: "Cannot connect to server" or "Failed to load"

**Solutions:**

1. **Check server is running:**
   ```bash
   # If local:
   curl http://localhost:3000/index.html
   
   # If deployed:
   curl https://your-domain.com/index.html
   ```

2. **Verify firewall settings:**
   - Allow port 3000 (or your port) through firewall
   - Check corporate proxy settings

3. **Test URL accessibility:**
   - Open URL directly in browser
   - Check for HTTPS certificate errors
   - Verify CORS headers

4. **Check manifest URLs:**
   - All URLs must be publicly accessible
   - URLs must use HTTPS (except localhost for testing)
   - No trailing slashes on URLs

5. **Verify DNS:**
   - Ensure domain resolves correctly
   - Try pinging the server
   - Check for DNS propagation delays

---

## 🔑 API/Authentication Issues

### Issue: API calls failing or "Unauthorized"

**Solutions:**

1. **Verify API key:**
   ```javascript
   // Check your API key is set correctly
   console.log('API Key set:', !!process.env.ANTHROPIC_API_KEY);
   ```

2. **Check API key format:**
   - Should start with `sk-ant-`
   - No extra spaces or quotes
   - Not expired or revoked

3. **Verify API credits:**
   - Log into https://console.anthropic.com/
   - Check your usage and balance
   - Add payment method if needed

4. **Test API directly:**
   ```bash
   curl https://api.anthropic.com/v1/messages \
     -H "Content-Type: application/json" \
     -H "x-api-key: YOUR_KEY" \
     -H "anthropic-version: 2023-06-01" \
     -d '{
       "model": "claude-sonnet-4-20250514",
       "max_tokens": 100,
       "messages": [{"role": "user", "content": "Hello"}]
     }'
   ```

5. **Check rate limits:**
   - Anthropic has rate limits
   - Implement retry logic
   - Add exponential backoff

---

## 🎨 UI/Display Issues

### Issue: Blank screen or styling broken

**Solutions:**

1. **Check browser console (F12):**
   - Look for JavaScript errors
   - Check for failed network requests
   - Verify React is loading

2. **Verify CDN links:**
   - React CDN accessible
   - Babel standalone loading
   - Google Fonts loading

3. **Check CSS:**
   - Styles applied correctly
   - No conflicting Office styles
   - Fonts loading properly

4. **Test in different browsers:**
   - Try Chrome, Edge, Firefox
   - Check browser compatibility
   - Update browser to latest version

5. **Disable browser extensions:**
   - Ad blockers might interfere
   - Try in incognito/private mode

---

## 📝 Manifest Issues

### Issue: "Manifest validation failed"

**Solutions:**

1. **Validate manifest:**
   ```bash
   npm run validate
   ```

2. **Common manifest errors:**
   
   **Invalid ID:**
   ```xml
   <!-- Wrong -->
   <Id>my-addin</Id>
   
   <!-- Correct - must be GUID -->
   <Id>12345678-1234-1234-1234-123456789012</Id>
   ```

   **Invalid URL:**
   ```xml
   <!-- Wrong -->
   <SourceLocation DefaultValue="http://example.com"/>
   
   <!-- Correct - must be HTTPS (except localhost) -->
   <SourceLocation DefaultValue="https://example.com"/>
   ```

   **Missing required fields:**
   - Check all required elements present
   - Verify version format (1.0.0.0)
   - Ensure proper XML structure

3. **Regenerate GUID:**
   - Visit https://www.guidgenerator.com/
   - Generate new GUID
   - Update manifest

4. **Check XML syntax:**
   - All tags properly closed
   - No invalid characters
   - Proper namespace declarations

---

## 💬 Email Generation Issues

### Issue: Generated email is poor quality or errors

**Solutions:**

1. **Improve prompts:**
   ```javascript
   // Add more specific instructions
   const systemPrompt = `You are an expert email writer...
   
   Additional rules:
   - Use professional language
   - Keep paragraphs short (2-3 sentences)
   - Include clear call-to-action
   - Match tone exactly: ${selectedTone}
   `;
   ```

2. **Add examples:**
   ```javascript
   // Include few-shot examples in system prompt
   system: `Examples of ${tone} emails:
   
   Input: "Need to schedule meeting"
   Output: "Hi [Name],
   
   I'd like to schedule a meeting to discuss [topic]. Would you be available next week?
   
   Best regards"`
   ```

3. **Adjust max_tokens:**
   ```javascript
   max_tokens: 1500  // Increase if emails are cut off
   ```

4. **Handle context better:**
   ```javascript
   // Truncate very long reply context
   const contextLimit = 2000;
   const truncatedContext = replyingTo.slice(0, contextLimit);
   ```

5. **Add retry logic:**
   ```javascript
   const maxRetries = 3;
   for (let i = 0; i < maxRetries; i++) {
     try {
       const response = await fetch(...);
       break;
     } catch (error) {
       if (i === maxRetries - 1) throw error;
       await new Promise(r => setTimeout(r, 1000 * (i + 1)));
     }
   }
   ```

---

## 🔌 Insert into Outlook Issues

### Issue: Can't insert email into Outlook

**Solutions:**

1. **Verify in compose mode:**
   - Must be composing new email
   - Not in read mode
   - Not in reply mode (unless designed for it)

2. **Check permissions:**
   ```xml
   <!-- In manifest.xml -->
   <Permissions>ReadWriteItem</Permissions>
   ```

3. **Use correct API:**
   ```javascript
   // Set body
   Office.context.mailbox.item.body.setAsync(
     emailText,
     { coercionType: Office.CoercionType.Text },
     (result) => {
       if (result.status !== Office.AsyncResultStatus.Succeeded) {
         console.error('Failed:', result.error);
       }
     }
   );
   ```

4. **Try HTML format:**
   ```javascript
   // Convert newlines to <br> for HTML
   const htmlEmail = emailText.replace(/\n/g, '<br>');
   Office.context.mailbox.item.body.setAsync(
     htmlEmail,
     { coercionType: Office.CoercionType.Html },
     callback
   );
   ```

5. **Fallback to clipboard:**
   ```javascript
   // If insertion fails, use clipboard
   try {
     await navigator.clipboard.writeText(emailText);
     alert('Email copied to clipboard. Paste it manually.');
   } catch (error) {
     console.error('Clipboard failed:', error);
   }
   ```

---

## 🐛 JavaScript Errors

### Issue: Console shows errors

**Common errors and fixes:**

1. **"Office is not defined"**
   ```html
   <!-- Ensure Office.js loads first -->
   <script src="https://appsforoffice.microsoft.com/lib/1/hosted/office.js"></script>
   ```

2. **"React is not defined"**
   ```html
   <!-- Load React before Babel -->
   <script src="https://unpkg.com/react@18/umd/react.production.min.js"></script>
   <script src="https://unpkg.com/react-dom@18/umd/react-dom.production.min.js"></script>
   <script src="https://unpkg.com/@babel/standalone/babel.min.js"></script>
   ```

3. **"CORS policy blocked"**
   ```javascript
   // Add CORS headers on backend
   app.use(cors({
     origin: 'https://your-frontend.com',
     credentials: true
   }));
   ```

4. **"Failed to fetch"**
   - Check network tab in devtools
   - Verify URL is correct
   - Check if backend is running
   - Verify API endpoint exists

5. **State update errors**
   ```javascript
   // Ensure component is mounted
   useEffect(() => {
     let mounted = true;
     
     const loadData = async () => {
       const data = await fetch(...);
       if (mounted) {
         setData(data);
       }
     };
     
     loadData();
     return () => { mounted = false; };
   }, []);
   ```

---

## 📱 Platform-Specific Issues

### Windows Issues

1. **Add-in doesn't load:**
   - Clear IE cache (Outlook uses IE engine on some versions)
   - Delete: `%LocalAppData%\Microsoft\Windows\INetCache\`

2. **HTTPS certificate errors:**
   - Install certificate in Windows cert store
   - Use proper CA-signed certificate

3. **Slow performance:**
   - Disable hardware acceleration in Outlook
   - Update graphics drivers

### Mac Issues

1. **Add-in crashes:**
   - Update to latest macOS
   - Repair Outlook installation
   - Reset Outlook preferences

2. **Keyboard shortcuts conflict:**
   - Remap shortcuts in Outlook preferences
   - Use different key combinations

### Outlook Web Issues

1. **Add-in not showing:**
   - Clear browser cache
   - Try different browser
   - Check if organization allows add-ins

2. **Loading slowly:**
   - Check network tab for slow requests
   - Optimize images and assets
   - Enable CDN caching

---

## 🔍 Debugging Tips

### Enable Debug Mode

```javascript
// Add at top of index.html
const DEBUG = true;

function debugLog(...args) {
  if (DEBUG) {
    console.log('[EMAIL COMPOSER]', ...args);
  }
}

// Use throughout code
debugLog('Generating email with tone:', selectedTone);
debugLog('API response:', data);
```

### Check Office.js Initialization

```javascript
Office.onReady((info) => {
  console.log('Office initialized');
  console.log('Host:', info.host);
  console.log('Platform:', info.platform);
  
  if (info.host !== Office.HostType.Outlook) {
    console.error('Not running in Outlook!');
  }
});
```

### Monitor API Calls

```javascript
// Wrap fetch with logging
const originalFetch = window.fetch;
window.fetch = async (...args) => {
  console.log('Fetch called:', args[0]);
  const response = await originalFetch(...args);
  console.log('Fetch response:', response.status);
  return response;
};
```

### Test Office API Availability

```javascript
// Check what's available
console.log('Office APIs:', {
  mailbox: !!Office.context.mailbox,
  item: !!Office.context.mailbox?.item,
  body: !!Office.context.mailbox?.item?.body,
  displayReplyForm: !!Office.context.mailbox?.item?.displayReplyForm
});
```

---

## 📊 Performance Issues

### Issue: Add-in is slow

**Solutions:**

1. **Optimize API calls:**
   - Debounce user input
   - Cache responses when possible
   - Use smaller max_tokens

2. **Optimize frontend:**
   - Minimize React re-renders
   - Use React.memo for components
   - Lazy load heavy components

3. **Optimize assets:**
   - Compress images
   - Minify CSS/JS
   - Enable gzip compression

4. **Use CDN:**
   - Serve static assets from CDN
   - Enable browser caching

---

## 🆘 Still Having Issues?

1. **Check the logs:**
   - Browser console (F12)
   - Network tab
   - Server logs (if applicable)

2. **Search documentation:**
   - Office Add-ins docs
   - Anthropic API docs
   - Stack Overflow

3. **Create minimal reproduction:**
   - Isolate the issue
   - Test in isolation
   - Share with community

4. **Contact support:**
   - Anthropic support for API issues
   - Microsoft for Office add-in issues
   - GitHub issues for community help

---

## ✅ Verification Checklist

When debugging, verify:

- [ ] Server is running and accessible
- [ ] URLs use HTTPS (except localhost)
- [ ] API key is valid and has credits
- [ ] Manifest is valid XML
- [ ] All required files present
- [ ] CORS configured correctly
- [ ] Office.js loads successfully
- [ ] No JavaScript errors in console
- [ ] Network requests succeed
- [ ] Outlook version is supported
- [ ] Add-in permissions granted
- [ ] Browser/Outlook cache cleared

---

Remember: Most issues are configuration-related. Double-check your setup against the installation guide!
