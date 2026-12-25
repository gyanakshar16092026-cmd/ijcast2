@echo off
echo ========================================
echo IJCAST Payment System Deployment
echo ========================================
echo.

REM Check if logged in
echo Step 1: Checking Supabase login status...
supabase projects list >nul 2>&1
if %errorlevel% neq 0 (
    echo You are not logged in to Supabase.
    echo Opening browser for login...
    supabase login
    if %errorlevel% neq 0 (
        echo ERROR: Login failed. Please try again.
        pause
        exit /b 1
    )
)
echo ✓ Logged in to Supabase
echo.

REM Link project
echo Step 2: Linking to Supabase project...
supabase link --project-ref wnextwrzgxrrmmuuabtv
if %errorlevel% neq 0 (
    echo ERROR: Failed to link project
    echo Please make sure you have access to the project.
    pause
    exit /b 1
)
echo ✓ Project linked
echo.

REM Deploy Edge Functions
echo Step 3: Deploying Edge Functions...
echo.
echo Deploying create-cashfree-order...
supabase functions deploy create-cashfree-order --no-verify-jwt
if %errorlevel% neq 0 (
    echo ERROR: Failed to deploy create-cashfree-order
    pause
    exit /b 1
)
echo ✓ create-cashfree-order deployed
echo.

echo Deploying verify-payment...
supabase functions deploy verify-payment --no-verify-jwt
if %errorlevel% neq 0 (
    echo ERROR: Failed to deploy verify-payment
    pause
    exit /b 1
)
echo ✓ verify-payment deployed
echo.

echo Deploying cashfree-webhook...
supabase functions deploy cashfree-webhook --no-verify-jwt
if %errorlevel% neq 0 (
    echo ERROR: Failed to deploy cashfree-webhook
    pause
    exit /b 1
)
echo ✓ cashfree-webhook deployed
echo.

REM Set secrets
echo Step 4: Setting environment variables...
echo.
echo IMPORTANT: You need to set your Cashfree credentials manually:
echo.
echo Run these commands with YOUR actual Cashfree credentials:
echo.
echo   supabase secrets set CASHFREE_APP_ID=your_app_id_here
echo   supabase secrets set CASHFREE_SECRET_KEY=your_secret_key_here
echo.
echo Or set them via the Supabase Dashboard:
echo   https://supabase.com/dashboard/project/wnextwrzgxrrmmuuabtv/settings/functions
echo.

REM List deployed functions
echo Step 5: Verifying deployment...
supabase functions list
echo.

echo ========================================
echo Deployment Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Set your Cashfree credentials (see above)
echo 2. Test the payment form at http://localhost:5173
echo 3. Check browser console for any errors
echo.
pause
