-- =====================================================
-- ADD LEVEL_TAG COLUMN TO EDUCATION_ITEMS TABLE
-- =====================================================
-- This migration script adds a new 'level_tag' column to the
-- education_items table to support efficient filtering by CEFR level
-- =====================================================

-- Add level_tag column to education_items table
-- This column is nullable to support existing records
ALTER TABLE education_items 
ADD COLUMN IF NOT EXISTS level_tag TEXT;

-- Add comment to column
COMMENT ON COLUMN education_items.level_tag IS 'Primary CEFR level tag: "A1", "A2", "B1", "B2" (for filtering by level)';

-- Create index on level_tag for faster filtering
CREATE INDEX IF NOT EXISTS idx_education_items_level_tag ON education_items(level_tag);

-- Create composite index on category and level_tag for efficient filtering
CREATE INDEX IF NOT EXISTS idx_education_items_category_level_tag 
ON education_items(category, level_tag) 
WHERE category IS NOT NULL AND level_tag IS NOT NULL;

-- Optional: Update existing records with a default level_tag if needed
-- Uncomment and modify the following line if you want to set a default level_tag for existing records
-- UPDATE education_items SET level_tag = 'A1' WHERE level_tag IS NULL AND category = 'listening_time';

