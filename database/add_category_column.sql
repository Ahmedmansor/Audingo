-- =====================================================
-- ADD CATEGORY COLUMN TO EDUCATION_ITEMS TABLE
-- =====================================================
-- This migration script adds a new 'category' column to the
-- education_items table to differentiate content types (e.g., "song", "listening_time")
-- =====================================================

-- Add category column to education_items table
-- This column is nullable to support existing records
ALTER TABLE education_items 
ADD COLUMN IF NOT EXISTS category TEXT;

-- Add comment to column
COMMENT ON COLUMN education_items.category IS 'Content type identifier: "song", "listening_time", etc.';

-- Optional: Update existing records with a default category if needed
-- Uncomment and modify the following line if you want to set a default category for existing records
-- UPDATE education_items SET category = 'song' WHERE category IS NULL;

-- Optional: Create index on category for faster filtering if needed
-- Uncomment the following line if you plan to frequently filter by category
-- CREATE INDEX IF NOT EXISTS idx_education_items_category ON education_items(category);

