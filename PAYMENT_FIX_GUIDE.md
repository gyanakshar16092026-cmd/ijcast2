# Payment Error Fix Guide - IJCAST

## Problem
You're getting this error when trying to make a payment:
```
Edge function error details: Object
Create order error: Error: Failed to send a request to the Edge Function
```

## Root Cause
The Supabase Edge Functions need to be deployed and configured with Cashfree API credentials.

## Solution Steps

### Step 1: Deploy Edge Functions to Supabase

Run these commands one by one:

```bash
# Login to Supabase (this will open a browser)
supabase login

# Link to your project
supabase link --project-ref wnextwrzgxrrmmuuabtv

# Deploy all edge functions
supabase functions deploy create-cashfree-order
supabase functions deploy verify-payment
supabase functions deploy cashfree-webhook
```

### Step 2: Set Environment Variables (Secrets) in Supabase

You need to set these secrets in your Supabase project:

```bash
# Set Cashfree credentials
supabase secrets set CASHFREE_APP_ID=your_cashfree_app_id_here
supabase secrets set CASHFREE_SECRET_KEY=your_cashfree_secret_key_here

# The SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are automatically available
```

**Where to find your Cashfree credentials:**
1. Go to https://merchant.cashfree.com/
2. Login to your Cashfree dashboard
3. Navigate to: **Developers** → **API Keys**
4. Copy your **App ID** and **Secret Key**

### Step 3: Verify Edge Functions Are Running

Run this test command:

```bash
# Test the create-cashfree-order function
supabase functions serve create-cashfree-order
```

### Alternative: Set Secrets via Supabase Dashboard

If CLI doesn't work, you can set secrets via the web dashboard:

1. Go to: https://supabase.com/dashboard/project/wnextwrzgxrrmmuuabtv/settings/functions
2. Click on **Edge Functions** in left sidebar
3. Click on **Environment Variables**
4. Add these variables:
   - `CASHFREE_APP_ID` = your Cashfree App ID
   - `CASHFREE_SECRET_KEY` = your Cashfree Secret Key

### Step 4: Test the Payment Flow

After deploying:

1. Refresh your website (http://localhost:5173)
2. Try the payment form again
3. Check the browser console for any new errors

## Quick Troubleshooting

### Error: "Login Required"
Run: `supabase login`

### Error: "Project not linked"
Run: `supabase link --project-ref wnextwrzgxrrmmuuabtv`

### Error: "Cashfree credentials not configured"
Make sure you've set the secrets (Step 2)

### Error: "Return URL must use HTTPS"
This is expected on localhost. For testing:
- Deploy to Vercel/Netlify (free), OR
- Use Cashfree's test/sandbox environment

## Need Help?

If you get stuck, share:
1. The exact error message
2. Output of: `supabase functions list`
3. Your Cashfree environment (sandbox/production)

---

## For Production Deployment

When deploying to Vercel/Netlify:

1. Make sure your production URL is HTTPS
2. Edge functions will work automatically
3. Payment flow will redirect to your domain after payment
4. Update the return URL in paymentService.js if needed
