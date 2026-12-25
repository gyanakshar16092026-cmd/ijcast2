@echo off
echo ========================================
echo Testing Payment System
echo ========================================
echo.
echo Opening test page in your browser...
echo.
start test-cashfree-credentials.html
echo.
echo ========================================
echo Test Instructions:
echo ========================================
echo.
echo 1. Fill in the test form (default values are fine)
echo 2. Click "Test Edge Function"
echo 3. You should see a SUCCESS message with:
echo    - Order ID
echo    - Payment Session ID
echo    - Amount
echo.
echo If you see SUCCESS - your payment system works!
echo If you see ERROR - check the error details shown
echo.
echo ========================================
echo.
pause
