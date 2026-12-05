# 🔐 Cashfree Domain Whitelisting Guide

## Current Issue
Your payment is showing: "domain not enabled or approved"

## Solution: Whitelist Your Domain

### Step 1: Login to Cashfree Dashboard
1. Go to: https://merchant.cashfree.com/
2. Login with your credentials

### Step 2: Navigate to Whitelisting
1. Click on **"Developers"** in the left sidebar
2. Click on **"Whitelisting"**
3. Or directly go to: https://bit.ly/3Xkt3RJ

### Step 3: Add Your Domains

Add these domains to the whitelist:

```
https://www.ijrtonline.org
https://ijrtonline.org
```

**Important**: Make sure to add BOTH `www` and non-`www` versions!

### Step 4: Save and Test

1. Click **"Add"** or **"Save"**
2. Wait 2-3 minutes for changes to propagate
3. Test payment on: https://www.ijrtonline.org/apc

---

## For Testing (Optional)

If you want to test on localhost:
```
http://localhost:5173
```

---

## Expected Result After Whitelisting

✅ Payment page should open successfully
✅ User can select payment method (UPI/Card/NetBanking)
✅ Payment can be completed
✅ Redirect back to your site after payment

---

## If Payment Still Doesn't Work

Check these:

### 1. Environment Variables
Make sure your production site has these env variables:
```
VITE_SUPABASE_URL=https://ccethswedisoehyxujqt.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNjZXRoc3dlZGlzb2VoeXh1anF0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzE1MzQ2MzAsImV4cCI6MjA0NzExMDYzMH0.LMYwqLKz_9DJMZRs7qYvW3Ug7M9jB0BUPcE5h9xGN-I
VITE_CASHFREE_ENVIRONMENT=production
```

### 2. Edge Functions Status
Verify edge functions are deployed:
- Go to: https://supabase.com/dashboard/project/ccethswedisoehyxujqt
- Click "Edge Functions"
- Ensure `create-cashfree-order` is deployed

### 3. Cashfree Credentials
Verify these are set in Supabase Edge Functions secrets:
- `CASHFREE_APP_ID`
- `CASHFREE_SECRET_KEY`

---

## Quick Test

After whitelisting, you can quickly test by:

1. Go to: https://www.ijrtonline.org/apc
2. Click "Proceed to Payment"
3. Fill form with test data:
   - Name: Test Author
   - Email: test@example.com
   - Phone: +919999999999
   - Manuscript ID: TEST123
   - Author Type: Indian / Foreign
4. Click "Pay"
5. Should redirect to Cashfree payment page ✅

---

## Need Help?

- **Cashfree Support**: https://docs.cashfree.com
- **Supabase Dashboard**: https://supabase.com/dashboard/project/ccethswedisoehyxujqt
- **Whitelisting Page**: https://bit.ly/3Xkt3RJ
