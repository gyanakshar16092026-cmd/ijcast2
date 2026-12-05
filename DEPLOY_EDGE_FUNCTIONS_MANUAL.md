# Manual Edge Function Deployment Guide

## Issue
Your CLI doesn't have permission to deploy edge functions. You need to deploy manually through the Supabase Dashboard.

## Step-by-Step Instructions

### 1. Access Your Supabase Dashboard
Go to: https://supabase.com/dashboard/project/ccethswedisoehyxujqt

### 2. Navigate to Edge Functions
- Click on **"Edge Functions"** in the left sidebar
- You should see the Edge Functions page

### 3. Deploy Each Function

You need to deploy these 3 functions:

#### Function 1: create-cashfree-order

1. Click **"Create a new function"** or **"New Edge Function"**
2. Function name: `create-cashfree-order`
3. Copy and paste the code from: `supabase/functions/create-cashfree-order/index.ts`
4. Click **"Deploy"**

#### Function 2: verify-payment

1. Click **"Create a new function"**
2. Function name: `verify-payment`
3. Copy and paste the code from: `supabase/functions/verify-payment/index.ts`
4. Click **"Deploy"**

#### Function 3: cashfree-webhook

1. Click **"Create a new function"**
2. Function name: `cashfree-webhook`
3. Copy and paste the code from: `supabase/functions/cashfree-webhook/index.ts`
4. Click **"Deploy"**

### 4. Configure Environment Variables (CRITICAL!)

After deploying the functions, you MUST set these environment variables:

1. Go to **Project Settings** (gear icon in sidebar)
2. Navigate to **Edge Functions** section
3. Click on **"Manage Secrets"** or **"Environment Variables"**
4. Add these variables:

```
CASHFREE_APP_ID = your_cashfree_app_id_here
CASHFREE_SECRET_KEY = your_cashfree_secret_key_here
```

**Where to get Cashfree credentials:**
- Login to Cashfree Dashboard: https://merchant.cashfree.com/
- Go to Developers → API Keys
- Use **Production** credentials (not Sandbox)

### 5. Test the Deployment

After deployment, the edge function should be accessible at:
```
https://wnextwrzgxrrmmuuabtv.supabase.co/functions/v1/create-cashfree-order
```

You can test it by trying the payment flow again in your app.

### 6. Verify Edge Function Status

In the Edge Functions dashboard, you should see:
- ✅ create-cashfree-order (deployed)
- ✅ verify-payment (deployed)
- ✅ cashfree-webhook (deployed)

Each function should show:
- Status: **Active**
- Last deployed: Recent timestamp

## Troubleshooting

### If you still get 403 errors:
- Check that your account has "Developer" or "Owner" role in the organization
- Contact the project owner to grant you permissions

### If you don't see the Edge Functions menu:
- Your plan might not support Edge Functions
- Upgrade to Pro plan or higher

### If deployment fails:
- Check that the code doesn't have syntax errors
- Ensure all imports are using Deno-compatible URLs
- Check the deployment logs for specific errors

## Alternative: Use Supabase CLI with Access Token

If manual deployment is too tedious, you can:

1. Go to: https://supabase.com/dashboard/account/tokens
2. Generate a new access token
3. Set it as environment variable:
   ```powershell
   $env:SUPABASE_ACCESS_TOKEN="your_token_here"
   supabase functions deploy create-cashfree-order
   ```

## Need Help?

If you encounter any issues:
1. Check the Edge Functions logs in the dashboard
2. Look for error messages in the browser console when making payments
3. Verify that environment variables are set correctly
