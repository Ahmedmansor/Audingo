-- =====================================================
-- SUPABASE DATABASE SCHEMA FOR EDUCATION ITEMS
-- =====================================================
-- This file contains the SQL schema for migrating from JSON files to Supabase
-- Based on: Heartstrings and Goodbyes.json and education_item_model.dart
-- =====================================================

-- =====================================================
-- STEP 1: Create Education Items Table
-- =====================================================
-- This table stores the main education items (songs/lessons)
-- Each education item has a title, image, song URL, video ID, and level distribution
CREATE TABLE IF NOT EXISTS education_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    image TEXT,
    song_url TEXT NOT NULL,
    video_id TEXT,
    level JSONB, -- Stores level distribution like: {"A1": "5%", "A2": "10%", ...}
    category TEXT, -- Content type: "song", "listening_time", etc.
    level_tag TEXT, -- Primary CEFR level tag: "A1", "A2", "B1", "B2" (for filtering)
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comment to table
COMMENT ON TABLE education_items IS 'Main table for education items (songs/lessons)';

-- Create index on title for faster searches
CREATE INDEX IF NOT EXISTS idx_education_items_title ON education_items(title);

-- =====================================================
-- STEP 2: Create Subtitle Entries Table
-- =====================================================
-- This table stores individual subtitle lines with timing information
-- Each subtitle entry belongs to one education item
CREATE TABLE IF NOT EXISTS subtitle_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    education_item_id UUID NOT NULL REFERENCES education_items(id) ON DELETE CASCADE,
    start_time TEXT NOT NULL, -- Format: "00:00:10,200"
    end_time TEXT NOT NULL,   -- Format: "00:00:16,000"
    english_line TEXT NOT NULL,
    arabic_translation TEXT,
    grammar_note TEXT,
    cultural_note TEXT,
    order_index INTEGER NOT NULL DEFAULT 0, -- To maintain the order of subtitles
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comment to table
COMMENT ON TABLE subtitle_entries IS 'Individual subtitle lines with timing and translations';

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_subtitle_entries_education_item_id ON subtitle_entries(education_item_id);
CREATE INDEX IF NOT EXISTS idx_subtitle_entries_order_index ON subtitle_entries(education_item_id, order_index);

-- =====================================================
-- STEP 3: Create Vocabulary Items Table
-- =====================================================
-- This table stores vocabulary words associated with each subtitle entry
-- Each vocabulary item has word, Arabic translation, pronunciation, and examples
CREATE TABLE IF NOT EXISTS vocabulary_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    subtitle_id UUID NOT NULL REFERENCES subtitle_entries(id) ON DELETE CASCADE,
    word TEXT NOT NULL,
    arabic TEXT NOT NULL,
    pronunciation TEXT, -- Format: "/ˈpɜːrpəs/"
    examples JSONB, -- Array of example strings: ["Example 1", "Example 2"]
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comment to table
COMMENT ON TABLE vocabulary_items IS 'Vocabulary words associated with subtitle entries';

-- Create index for faster lookups
CREATE INDEX IF NOT EXISTS idx_vocabulary_items_subtitle_id ON vocabulary_items(subtitle_id);
CREATE INDEX IF NOT EXISTS idx_vocabulary_items_word ON vocabulary_items(word);

-- =====================================================
-- STEP 4: Create Vocabulary Words Table
-- =====================================================
-- This table stores the main vocabulary words list for each education item
-- These are the words that appear in the words array of EducationItemModel
CREATE TABLE IF NOT EXISTS vocabulary_words (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    education_item_id UUID NOT NULL REFERENCES education_items(id) ON DELETE CASCADE,
    arabic TEXT NOT NULL,
    english TEXT NOT NULL,
    example TEXT, -- The "Example" field from the JSON
    order_index INTEGER NOT NULL DEFAULT 0, -- To maintain the order
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comment to table
COMMENT ON TABLE vocabulary_words IS 'Main vocabulary words list for each education item';

-- Create indexes
CREATE INDEX IF NOT EXISTS idx_vocabulary_words_education_item_id ON vocabulary_words(education_item_id);
CREATE INDEX IF NOT EXISTS idx_vocabulary_words_order_index ON vocabulary_words(education_item_id, order_index);

-- =====================================================
-- STEP 5: Create Questions and Answers Table
-- =====================================================
-- This table stores quiz questions and answers for each education item
-- Questions and answers are stored as arrays but kept synchronized
CREATE TABLE IF NOT EXISTS quiz_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    education_item_id UUID NOT NULL REFERENCES education_items(id) ON DELETE CASCADE,
    questions JSONB NOT NULL, -- Array of question strings in Arabic
    answers JSONB NOT NULL,     -- Array of answer strings in English
    -- Ensure questions and answers arrays have the same length
    CONSTRAINT quiz_items_length_check CHECK (
        jsonb_array_length(questions) = jsonb_array_length(answers)
    ),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(education_item_id) -- One quiz per education item
);

-- Add comment to table
COMMENT ON TABLE quiz_items IS 'Quiz questions and answers for each education item';

-- Create index
CREATE INDEX IF NOT EXISTS idx_quiz_items_education_item_id ON quiz_items(education_item_id);

-- =====================================================
-- STEP 6: Create Updated At Trigger Function
-- =====================================================
-- This function automatically updates the updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- STEP 7: Create Triggers for Updated At
-- =====================================================
-- Apply the trigger to all tables that have updated_at column
CREATE TRIGGER update_education_items_updated_at
    BEFORE UPDATE ON education_items
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_subtitle_entries_updated_at
    BEFORE UPDATE ON subtitle_entries
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_vocabulary_items_updated_at
    BEFORE UPDATE ON vocabulary_items
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_vocabulary_words_updated_at
    BEFORE UPDATE ON vocabulary_words
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_quiz_items_updated_at
    BEFORE UPDATE ON quiz_items
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- STEP 8: Enable Row Level Security (RLS)
-- =====================================================
-- Enable RLS on all tables (adjust policies based on your needs)

ALTER TABLE education_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE subtitle_entries ENABLE ROW LEVEL SECURITY;
ALTER TABLE vocabulary_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE vocabulary_words ENABLE ROW LEVEL SECURITY;
ALTER TABLE quiz_items ENABLE ROW LEVEL SECURITY;

-- Create a policy that allows public read access (adjust based on your needs)
-- For development, you might want to allow all operations
-- For production, you should create more restrictive policies

-- Policy for education_items (public read access)
CREATE POLICY "Allow public read access on education_items"
    ON education_items FOR SELECT
    USING (true);

-- Policy for subtitle_entries (public read access)
CREATE POLICY "Allow public read access on subtitle_entries"
    ON subtitle_entries FOR SELECT
    USING (true);

-- Policy for vocabulary_items (public read access)
CREATE POLICY "Allow public read access on vocabulary_items"
    ON vocabulary_items FOR SELECT
    USING (true);

-- Policy for vocabulary_words (public read access)
CREATE POLICY "Allow public read access on vocabulary_words"
    ON vocabulary_words FOR SELECT
    USING (true);

-- Policy for quiz_items (public read access)
CREATE POLICY "Allow public read access on quiz_items"
    ON quiz_items FOR SELECT
    USING (true);

-- =====================================================
-- STEP 9: Create Helper Views (Optional but Recommended)
-- =====================================================

-- View to get education items with their subtitle count
CREATE OR REPLACE VIEW education_items_with_stats AS
SELECT 
    ei.id,
    ei.title,
    ei.image,
    ei.song_url,
    ei.video_id,
    ei.level,
    ei.created_at,
    ei.updated_at,
    COUNT(DISTINCT se.id) as subtitle_count,
    COUNT(DISTINCT vw.id) as vocabulary_words_count,
    COUNT(DISTINCT qi.id) as has_quiz
FROM education_items ei
LEFT JOIN subtitle_entries se ON se.education_item_id = ei.id
LEFT JOIN vocabulary_words vw ON vw.education_item_id = ei.id
LEFT JOIN quiz_items qi ON qi.education_item_id = ei.id
GROUP BY ei.id, ei.title, ei.image, ei.song_url, ei.video_id, ei.level, ei.created_at, ei.updated_at;

-- View to get subtitle entries with their vocabulary
CREATE OR REPLACE VIEW subtitle_entries_with_vocabulary AS
SELECT 
    se.id,
    se.education_item_id,
    se.start_time,
    se.end_time,
    se.english_line,
    se.arabic_translation,
    se.grammar_note,
    se.cultural_note,
    se.order_index,
    COALESCE(
        jsonb_agg(
            jsonb_build_object(
                'id', vi.id,
                'word', vi.word,
                'arabic', vi.arabic,
                'pronunciation', vi.pronunciation,
                'examples', vi.examples
            )
        ) FILTER (WHERE vi.id IS NOT NULL),
        '[]'::jsonb
    ) as vocabulary
FROM subtitle_entries se
LEFT JOIN vocabulary_items vi ON vi.subtitle_id = se.id
GROUP BY se.id, se.education_item_id, se.start_time, se.end_time, 
         se.english_line, se.arabic_translation, se.grammar_note, 
         se.cultural_note, se.order_index;

-- =====================================================
-- END OF SCHEMA
-- =====================================================

