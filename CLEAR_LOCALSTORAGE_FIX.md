# 🔥 Fix: Hard Refresh Removes New Volumes/Issues

## 🐛 **The Problem**

You're RIGHT! The app is caching data in localStorage:

1. Create new volume/issue → Saves to database ✅
2. Shows in UI immediately ✅
3. Hard refresh (Ctrl+Shift+R) → Loads from OLD localStorage cache ❌
4. New volumes/issues disappear! ❌

## 🔍 **Root Cause**

Old localStorage keys are still present in your browser containing stale data. When you refresh, the app loads this old data instead of fetching fresh data from Supabase.

---

## ✅ **Quick Fix (30 Seconds)**

### **Option 1: Clear localStorage via Browser Console**

1. On your localhost site, press **F12** to open DevTools
2. Click **Console** tab
3. Paste this command and press Enter:

```javascript
localStorage.clear();
location.reload();
```

This clears ALL localStorage and refreshes the page.

### **Option 2: Clear Specific Keys**

If you want to keep some data:

```javascript
// Clear only volume/issue cache
['IJRT_volumes', 'IJRT_volumes_v2', 'IJRT_issues', 'IJRT_issues_v2'].forEach(key => localStorage.removeItem(key));
location.reload();
```

### **Option 3: Use Application Tab**

1. Press **F12**
2. Click **Application** tab
3. Expand **Local Storage** in left sidebar
4. Click your site URL
5. Find and delete:
   - `IJRT_volumes`
   - `IJRT_volumes_v2`
   - `IJRT_issues`  
   - `IJRT_issues_v2`
6. Refresh page

---

## 🛠️ **Permanent Fix (Code Change)**

The JournalContext already has code to clear stale localStorage, but it might not be catching all keys. Let me add a force-clear on mount:

