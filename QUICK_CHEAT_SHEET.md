# 🚀 Quick Cheat Sheet - Create Volumes & Issues

## Goal
Get 18 issue options in the dropdown when uploading papers!

---

## 📋 Checklist

### Part 1: Create Volumes (2 minutes)
Go to **Volume Management** → Click **"+ Add New Volume"** → Repeat 2 times:

- [ ] Volume 2, Year 2025, Status: Active → Save
- [ ] Volume 3, Year 2026, Status: Active → Save

### Part 2: Create Issues (3 minutes)
Go to **Issue Management** → Click **"+ Add New Issue"** → Repeat 18 times:

#### For Volume 1 (2024):
- [ ] Issue 1 - January-February 2024
- [ ] Issue 2 - March-April 2024
- [ ] Issue 3 - May-June 2024
- [ ] Issue 4 - July-August 2024
- [ ] Issue 5 - September-October 2024
- [ ] Issue 6 - November-December 2024

#### For Volume 2 (2025):
- [ ] Issue 1 - January-February 2025
- [ ] Issue 2 - March-April 2025
- [ ] Issue 3 - May-June 2025
- [ ] Issue 4 - July-August 2025
- [ ] Issue 5 - September-October 2025
- [ ] Issue 6 - November-December 2025

#### For Volume 3 (2026):
- [ ] Issue 1 - January-February 2026
- [ ] Issue 2 - March-April 2026
- [ ] Issue 3 - May-June 2026
- [ ] Issue 4 - July-August 2026
- [ ] Issue 5 - September-October 2026
- [ ] Issue 6 - November-December 2026

---

## 🎯 Quick Template

### Add Volume Form:
```
Volume Number: [2 or 3]
Year: [2025 or 2026]
Description: Complete Volume [X] - [Year]
Status: Active
```

### Add Issue Form:
```
Volume: [Select volume]
Issue Number: [1-6]
Month Range: [See pattern below]
Year: [Same as volume]
Publication Date: [Last day of range]
Is Published: ✓ (checked)
```

### Month Range Pattern:
```
Issue 1 → January - February
Issue 2 → March - April
Issue 3 → May - June
Issue 4 → July - August
Issue 5 → September - October
Issue 6 → November - December
```

---

## ✅ Verify

After creating everything:
1. Go to **Article Management**
2. Click **"+ Add New Article"**
3. Check **"Assigned Issue"** dropdown
4. Should show **18 options** ✨

---

## ⚡ Even Faster: Use SQL

Don't want to click 18+ times? Use the SQL script instead:

1. Go to: https://supabase.com/dashboard/project/wnextwrzgxrrmmuuabtv/sql
2. Copy content from: `create-volumes-issues.sql`
3. Click **RUN**
4. Done in 30 seconds! 🎉

---

**Choose your method:**
- 🖱️ **UI Method:** Visual, safer, 5 minutes
- ⚡ **SQL Method:** Faster, automatic, 30 seconds
