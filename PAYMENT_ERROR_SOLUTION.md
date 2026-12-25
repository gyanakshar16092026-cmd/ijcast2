# Payment Error - Complete Solution Guide

## 🔍 Problem Summary

**Error:** "Failed to send a request to the Edge Function"

**Location:** `paymentService.js:100` → `APCPaymentForm.jsx:108`

**Root Cause:** The Supabase Edge Functions need to be:
1. Deployed to your Supabase project
2. Configured with Cashfree API credentials

---

## ✅ Solution (3 Simple Steps)

### Step 1: Deploy Edge Functions

Open PowerShell/Command Prompt in your project folder and run:

```bash
# Run the automated deployment script
deploy-payment-system.bat
```

**OR manually:**

```bash
# 1. Login to Supabase
supabase login

# 2. Link your project
supabase link --project-ref wnextwrzgxrrmmuuabtv

# 3. Deploy the functions
supabase functions deploy create-cashfree-order --no-verify-jwt
supabase functions deploy verify-payment --no-verify-jwt
supabase functions deploy cashfree-webhook --no-verify-jwt
```

### Step 2: Set Cashfree Credentials

**Option A: Using CLI (Recommended)**

```bash
supabase secrets set CASHFREE_APP_ID=your_cashfree_app_id
supabase secrets set CASHFREE_SECRET_KEY=your_cashfree_secret_key
```

**Option B: Using Supabase Dashboard**

1. Go to: https://supabase.com/dashboard/project/wnextwrzgxrrmmuuabtv/settings/secrets
2. Click **"Add a new secret"**
3. Add these secrets:
   - Name: `CASHFREE_APP_ID`, Value: `your_app_id`
   - Name: `CASHFREE_SECRET_KEY`, Value: `your_secret_key`

**Where to find Cashfree credentials:**
- Login at: https://merchant.cashfree.com/
- Navigate to: **Developers** → **API Keys**
- Copy **App ID** and **Secret Key**

### Step 3: Test the Integration

**Option A: Use the test page**

1. Open: `test-cashfree-credentials.html` in your browser
2. Fill in the test data
3. Click "Test Edge Function"
4. Check if you get a success message

**Option B: Test on your site**

1. Go to: http://localhost:5173
2. Navigate to the payment form
3. Fill in payment details
4. Click "Pay"
5. You should be redirected to Cashfree payment page

---

## 🎯 Quick Fix Checklist

- [ ] Supabase CLI installed and logged in
- [ ] Edge Functions deployed to Supabase
- [ ] Cashfree credentials set as secrets
- [ ] Tested payment flow works
- [ ] Browser console shows no errors

---

## 🐛 Troubleshooting

### Error: "Login required"
**Solution:** Run `supabase login`

### Error: "Project not linked"
**Solution:** Run `supabase link --project-ref wnextwrzgxrrmmuuabtv`

### Error: "Cashfree credentials not configured"
**Solution:** Set secrets (Step 2 above)

### Error: "Return URL must use HTTPS"
**Cause:** You're testing on localhost
**Solutions:**
1. For testing: Deploy to Vercel/Netlify (free, automatic HTTPS)
2. For development: Use Cashfree sandbox mode
3. The function will continue and payment gateway will work

### Error: "403 Forbidden" when listing functions
**Cause:** Account permissions issue
**Solution:** Use Supabase Dashboard instead of CLI to check deployed functions

### Payment button does nothing
**Check:**
1. Open browser DevTools (F12)
2. Go to Console tab
3. Look for red error messages
4. Share the error here

---

## 🚀 For Production Deployment

When you're ready to deploy to production:

1. **Deploy to Vercel/Netlify:**
   ```bash
   # Install Vercel CLI
   npm i -g vercel
   
   # Deploy
   vercel
   ```

2. **Set environment variables in Vercel:**
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
   - `VITE_CASHFREE_ENVIRONMENT=production`

3. **Update Cashfree return URL** (automatic, no code change needed)

4. **Test payment flow on production domain**

---

## 📞 Need More Help?

If you're still stuck, provide:

1. **Output of:** `supabase functions list`
2. **Browser console errors** (press F12 → Console tab)
3. **Cashfree environment:** Sandbox or Production?
4. **Screenshot** of the error

---

## 📝 Files Created for You

1. **PAYMENT_FIX_GUIDE.md** - Detailed troubleshooting guide
2. **deploy-payment-system.bat** - Automated deployment script
3. **test-cashfree-credentials.html** - Test page for Edge Functions
4. **PAYMENT_ERROR_SOLUTION.md** (this file) - Complete solution

---

## ✨ What Happens After Fix?

Once everything is set up:

1. User fills payment form → ✅
2. Edge Function creates Cashfree order → ✅
3. User redirected to Cashfree payment page → ✅
4. User completes payment → ✅
5. Redirected back to your site with payment status → ✅
6. Webhook updates payment status in database → ✅

**You're all set! 🎉**
