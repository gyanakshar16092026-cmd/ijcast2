-- ========================================================
-- Create 6 Issues for ALL Existing Volumes
-- This script will add 6 bimonthly issues to every volume
-- ========================================================

DO $$
DECLARE
  vol_record RECORD;
BEGIN
  -- Loop through ALL volumes
  FOR vol_record IN SELECT id, volume_number, year FROM volumes ORDER BY year, volume_number
  LOOP
    -- Insert 6 bimonthly issues for each volume
    INSERT INTO issues (volume_id, issue_number, month_range, year, is_published, editorial_note, sort_order, created_at)
    VALUES
      (vol_record.id, 1, 'Jan–Feb', vol_record.year, true, 'Number 1 - Jan–Feb ' || vol_record.year, 1, NOW()),
      (vol_record.id, 2, 'Mar–Apr', vol_record.year, true, 'Number 2 - Mar–Apr ' || vol_record.year, 2, NOW()),
      (vol_record.id, 3, 'May–Jun', vol_record.year, true, 'Number 3 - May–Jun ' || vol_record.year, 3, NOW()),
      (vol_record.id, 4, 'Jul–Aug', vol_record.year, true, 'Number 4 - Jul–Aug ' || vol_record.year, 4, NOW()),
      (vol_record.id, 5, 'Sep–Oct', vol_record.year, true, 'Number 5 - Sep–Oct ' || vol_record.year, 5, NOW()),
      (vol_record.id, 6, 'Nov–Dec', vol_record.year, true, 'Number 6 - Nov–Dec ' || vol_record.year, 6, NOW())
    ON CONFLICT DO NOTHING;
    
    RAISE NOTICE 'Created 6 issues for Volume % (Year %)', vol_record.volume_number, vol_record.year;
  END LOOP;
END $$;

-- Verify: Count issues per volume
SELECT 
  v.volume_number,
  v.year,
  v.status,
  COUNT(i.id) as issue_count
FROM volumes v
LEFT JOIN issues i ON v.id = i.volume_id
GROUP BY v.id, v.volume_number, v.year, v.status
ORDER BY v.year DESC, v.volume_number DESC;

-- Check total counts
SELECT 
  (SELECT COUNT(*) FROM volumes) as total_volumes,
  (SELECT COUNT(*) FROM issues) as total_issues,
  (SELECT COUNT(*) FROM issues) / 6 as volumes_with_issues;
