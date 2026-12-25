-- ========================================================
-- Quick Setup: Create Multiple Volumes and Issues
-- Run this in Supabase SQL Editor to populate your database
-- ========================================================

-- Step 1: Insert Volumes for 2024, 2025, 2026
INSERT INTO volumes (volume_number, year, status, description) VALUES
  (1, 2024, 'Archived', 'Complete Volume 1 - 2024'),
  (2, 2025, 'Active', 'Complete Volume 2 - 2025'),
  (3, 2026, 'Active', 'Current Volume 3 - 2026')
ON CONFLICT DO NOTHING;

-- Step 2: Get volume IDs (we'll use them to insert issues)
-- Note: This assumes volumes were just created above

-- Step 3: Insert 6 Issues for Volume 1 (2024) - Bi-monthly
DO $$
DECLARE
  vol1_id UUID;
BEGIN
  SELECT id INTO vol1_id FROM volumes WHERE volume_number = 1 AND year = 2024 LIMIT 1;
  
  IF vol1_id IS NOT NULL THEN
    INSERT INTO issues (volume_id, issue_number, month_range, year, pub_date, is_published, sort_order) VALUES
      (vol1_id, 1, 'January - February', 2024, '2024-02-28', true, 1),
      (vol1_id, 2, 'March - April', 2024, '2024-04-30', true, 2),
      (vol1_id, 3, 'May - June', 2024, '2024-06-30', true, 3),
      (vol1_id, 4, 'July - August', 2024, '2024-08-31', true, 4),
      (vol1_id, 5, 'September - October', 2024, '2024-10-31', true, 5),
      (vol1_id, 6, 'November - December', 2024, '2024-12-31', true, 6)
    ON CONFLICT DO NOTHING;
  END IF;
END $$;

-- Step 4: Insert 6 Issues for Volume 2 (2025) - Bi-monthly
DO $$
DECLARE
  vol2_id UUID;
BEGIN
  SELECT id INTO vol2_id FROM volumes WHERE volume_number = 2 AND year = 2025 LIMIT 1;
  
  IF vol2_id IS NOT NULL THEN
    INSERT INTO issues (volume_id, issue_number, month_range, year, pub_date, is_published, sort_order) VALUES
      (vol2_id, 1, 'January - February', 2025, '2025-02-28', true, 1),
      (vol2_id, 2, 'March - April', 2025, '2025-04-30', true, 2),
      (vol2_id, 3, 'May - June', 2025, '2025-06-30', true, 3),
      (vol2_id, 4, 'July - August', 2025, '2025-08-31', true, 4),
      (vol2_id, 5, 'September - October', 2025, '2025-10-31', true, 5),
      (vol2_id, 6, 'November - December', 2025, '2025-12-31', true, 6)
    ON CONFLICT DO NOTHING;
  END IF;
END $$;

-- Step 5: Insert 6 Issues for Volume 3 (2026) - Bi-monthly
DO $$
DECLARE
  vol3_id UUID;
BEGIN
  SELECT id INTO vol3_id FROM volumes WHERE volume_number = 3 AND year = 2026 LIMIT 1;
  
  IF vol3_id IS NOT NULL THEN
    INSERT INTO issues (volume_id, issue_number, month_range, year, pub_date, is_published, sort_order) VALUES
      (vol3_id, 1, 'January - February', 2026, '2026-02-28', true, 1),
      (vol3_id, 2, 'March - April', 2026, '2026-04-30', true, 2),
      (vol3_id, 3, 'May - June', 2026, '2026-06-30', true, 3),
      (vol3_id, 4, 'July - August', 2026, '2026-08-31', true, 4),
      (vol3_id, 5, 'September - October', 2026, '2026-10-31', true, 5),
      (vol3_id, 6, 'November - December', 2026, '2026-12-31', true, 6)
    ON CONFLICT DO NOTHING;
  END IF;
END $$;

-- Step 6: Verify the data was created
SELECT 
  v.volume_number,
  v.year,
  COUNT(i.id) as issue_count
FROM volumes v
LEFT JOIN issues i ON v.id = i.volume_id
GROUP BY v.volume_number, v.year
ORDER BY v.year, v.volume_number;

-- You should see:
-- volume_number | year | issue_count
-- --------------|------|------------
--      1        | 2024 |      6
--      2        | 2025 |      6
--      3        | 2026 |      6

-- Now when you go to Article Manager, the "Assigned Issue" dropdown will show:
-- - Volume 1, Number 1 (2024)
-- - Volume 1, Number 2 (2024)
-- - Volume 1, Number 3 (2024)
-- ... and so on (18 total issues)
