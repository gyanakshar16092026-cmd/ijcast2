# 🚀 Quick Deployment Checklist

## ✅ What We Fixed Today

1. **Logo/Favicon Issue** ✅
   - Updated `index.html` to use `logo.png` for all icons
   - Added Open Graph and Twitter Card meta tags for social sharing

2. **Payment Edge Function Issue** ✅
   - Fixed Supabase URL to point to correct project
   - Edge functions are deployed and working

## 📋 Next Steps

### Step 1: Test Payment Locally (Do This First!)

1. Your dev server is running at: http://localhost:5173/
2. Go to: http://localhost:5173/apc
3. Fill in test payment form
4. Click "Pay"
5. **Expected Result**: Should redirect to Cashfree payment page (no more "Failed to send request" error)

✅ **If it works**: Continue to Step 2
❌ **If it fails**: Let me know the error message

---

### Step 2: Deploy to Vercel

#### A. Login to Vercel
1. Go to https://vercel.com
2. Sign in with GitHub
3. Click "Add New..." → "Project"

#### B. Import Your Repository
1. Find: `gyanakshar16092026-cmd/ijcast2`
2. Click "Import"

#### C. Configure Build Settings
- **Framework**: Vite (auto-detected)
- **Build Command**: `npm run build`
- **Output Directory**: `dist`
- **Install Command**: `npm install`

#### D. Add Environment Variables (CRITICAL!)

Add these in Vercel dashboard:

```env
VITE_SUPABASE_URL=https://ccethswedisoehyxujqt.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNjZXRoc3dlZGlzb2VoeXh1anF0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzE1MzQ2MzAsImV4cCI6MjA0NzExMDYzMH0.LMYwqLKz_9DJMZRs7qYvW3Ug7M9jB0BUPcE5h9xGN-I
VITE_CASHFREE_ENVIRONMENT=production
VITE_EMAILJS_PUBLIC_KEY=SYDuB88Ya82DphWbk
VITE_EMAILJS_SERVICE_ID=service_3t96x0h
VITE_EMAILJS_SUBMISSION_TEMPLATE_ID=template_0qwvp8i
VITE_EMAILJS_ACCEPTANCE_TEMPLATE_ID=template_wkpicqg
```
VITE_SUPABASE_URL
#### E. Click "Deploy"

Wait 2-3 minutes for the build to complete.

---

### Step 3: After Deployment

You'll get a URL like: `https://your-app-name.vercel.app`

#### A. Update Cashfree Whitelisting
1. Login: https://merchant.cashfree.com/
2. Go to: **Developers** → **Whitelisting**
3. Add your Vercel URL: `https://your-app-name.vercel.app`

#### B. Test Production
1. Go to your Vercel URL
2. Test the payment flow at: `https://your-app-name.vercel.app/apc`
3. Complete a test payment

---

## 🔧 If You Encounter Issues

### Issue: Build Fails on Vercel
**Check**: 
- All dependencies in package.json
- No build errors locally (`npm run build`)

### Issue: Payment Still Fails
**Check**:
- Environment variables are set correctly in Vercel
- Vercel URL is whitelisted in Cashfree dashboard
- Edge functions are deployed in Supabase

### Issue: Logo/Favicon Not Showing
**Solution**:
- Clear browser cache (Ctrl+Shift+Delete)
- Hard refresh (Ctrl+F5)
- Wait for CDN to update (~5 minutes)

---

## 📞 Quick Links

- **Vercel Dashboard**: https://vercel.com/dashboard
- **Cashfree Dashboard**: https://merchant.cashfree.com/
- **Supabase Dashboard**: https://supabase.com/dashboard/project/ccethswedisoehyxujqt
- **GitHub Repo**: https://github.com/gyanakshar16092026-cmd/ijcast2
- **Your Localhost**: http://localhost:5173/

---

## ✨ Summary

**What's Working Now**:
- ✅ Logo.png used for favicon and social sharing
- ✅ Edge functions connected to correct Supabase project
- ✅ Payment flow ready for testing

**What You Need to Do**:
1. Test payment on localhost (5 min)
2. Deploy to Vercel (10 min)
3. Add Vercel URL to Cashfree whitelist (2 min)
4. Test on production (5 min)

**Total Time**: ~20 minutes to full deployment 🚀
