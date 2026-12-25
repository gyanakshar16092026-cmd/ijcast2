# ⚡ QUICK FIX: Add More Volume/Issue Options

## Problem
When uploading papers, you can only select "Volume 1, Number 1 (2026)" - no other options available.

## ✅ Solution (3 Minutes)

### Step 1: Open Supabase SQL Editor

1. Go to: https://supabase.com/dashboard/project/wnextwrzgxrrmmuuabtv
2. Click **"SQL Editor"** in the left sidebar
3. Click **"New Query"**

### Step 2: Copy & Run This SQL

Copy this entire SQL script and paste it into the SQL Editor:

```sql
-- Create 3 Volumes (2024, 2025, 2026)
INSERT INTO volumes (volume_number, year, status, description) VALUES
  (1, 2024, 'Archived', 'Complete Volume 1 - 2024'),
  (2, 2025, 'Active', 'Complete Volume 2 - 2025'),
  (3, 2026, 'Active', 'Current Volume 3 - 2026')
ON CONFLICT DO NOTHING;

-- Create 6 Issues for Volume 1 (2024)
DO $$
DECLARE vol1_id UUID;
BEGIN
  SELECT id INTO vol1_id FROM volumes WHERE volume_number = 1 AND year = 2024 LIMIT 1;
  IF vol1_id IS NOT NULL THEN
    INSERT INTO issues (volume_id, issue_number, month_range, year, pub_date, is_published, sort_order) VALUES
      (vol1_id, 1, 'January - February', 2024, '2024-02-28', true, 1),
      (vol1_id, 2, 'March - April', 2024, '2024-04-30', true, 2),
      (vol1_id, 3, 'May - June', 2024, '2024-06-30', true, 3),
      (vol1_id, 4, 'July - August', 2024, '2024-08-31', true, 4),
      (vol1_id, 5, 'September - October', 2024, '2024-10-31', true, 5),
      (vol1_id, 6, 'November - December', 2024, '2024-12-31', true, 6);
  END IF;
END $$;

-- Create 6 Issues for Volume 2 (2025)
DO $$
DECLARE vol2_id UUID;
BEGIN
  SELECT id INTO vol2_id FROM volumes WHERE volume_number = 2 AND year = 2025 LIMIT 1;
  IF vol2_id IS NOT NULL THEN
    INSERT INTO issues (volume_id, issue_number, month_range, year, pub_date, is_published, sort_order) VALUES
      (vol2_id, 1, 'January - February', 2025, '2025-02-28', true, 1),
      (vol2_id, 2, 'March - April', 2025, '2025-04-30', true, 2),
      (vol2_id, 3, 'May - June', 2025, '2025-06-30', true, 3),
      (vol2_id, 4, 'July - August', 2025, '2025-08-31', true, 4),
      (vol2_id, 5, 'September - October', 2025, '2025-10-31', true, 5),
      (vol2_id, 6, 'November - December', 2025, '2025-12-31', true, 6);
  END IF;
END $$;

-- Create 6 Issues for Volume 3 (2026)
DO $$
DECLARE vol3_id UUID;
BEGIN
  SELECT id INTO vol3_id FROM volumes WHERE volume_number = 3 AND year = 2026 LIMIT 1;
  IF vol3_id IS NOT NULL THEN
    INSERT INTO issues (volume_id, issue_number, month_range, year, pub_date, is_published, sort_order) VALUES
      (vol3_id, 1, 'January - February', 2026, '2026-02-28', true, 1),
      (vol3_id, 2, 'March - April', 2026, '2026-04-30', true, 2),
      (vol3_id, 3, 'May - June', 2026, '2026-06-30', true, 3),
      (vol3_id, 4, 'July - August', 2026, '2026-08-31', true, 4),
      (vol3_id, 5, 'September - October', 2026, '2026-10-31', true, 5),
      (vol3_id, 6, 'November - December', 2026, '2026-12-31', true, 6);
  END IF;
END $$;
```

### Step 3: Click "RUN" button

The SQL will execute and create:
- ✅ 3 Volumes (2024, 2025, 2026)
- ✅ 18 Issues total (6 issues per volume)

### Step 4: Refresh Your Admin Panel

1. Go back to your site: http://localhost:5173
2. Login to admin
3. Go to **Article Manager**
4. Click **"Add New Article"**
5. Look at the **"Assigned Issue"** dropdown

**You'll now see 18 options!** 🎉
```
Volume 1, Number 1 (2024)
Volume 1, Number 2 (2024)
Volume 1, Number 3 (2024)
Volume 1, Number 4 (2024)
Volume 1, Number 5 (2024)
Volume 1, Number 6 (2024)
Volume 2, Number 1 (2025)
... and so on
```

---

## Alternative: Use Admin Panel UI

If you prefer using the UI instead of SQL:

### Create Volumes
1. Go to **Volume Management** in admin
2. Click **"Add New Volume"**
3. Enter: Volume 2, Year 2025, Active
4. Save
5. Repeat for Volume 3, Year 2026

### Create Issues
1. Go to **Issue / Number Management**
2. For each volume, create 6 issues:
   - Number 1: January - February
   - Number 2: March - April
   - Number 3: May - June
   - Number 4: July - August
   - Number 5: September - October
   - Number 6: November - December

---

## Verify It Worked

Run this query in Supabase SQL Editor:

```sql
SELECT 
  v.volume_number,
  v.year,
  COUNT(i.id) as issue_count
FROM volumes v
LEFT JOIN issues i ON v.id = i.volume_id
GROUP BY v.volume_number, v.year
ORDER BY v.year, v.volume_number;
```

Expected output:
```
 volume_number | year | issue_count 
---------------|------|-------------
       1       | 2024 |      6
       2       | 2025 |      6
       3       | 2026 |      6
```

✅ **Fixed!** You can now choose any volume/issue when uploading papers!

---

## Why This Happened

The dropdown displays ALL issues from your database:

```javascript
{issues.map(i => (
  <option key={i.id} value={i.id}>
    Volume {v?.volume_number}, Number {i.issue_number} ({i.year})
  </option>
))}
```

You only had 1 issue in your database, so the dropdown only showed 1 option. Now you have 18 issues, so you'll see 18 options! 🎊
