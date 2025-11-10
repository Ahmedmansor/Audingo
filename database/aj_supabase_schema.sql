-- =====================================================
-- SUPABASE DATABASE SCHEMA FOR AJ HOG MODEL (3-TIER STRUCTURE)
-- =====================================================
-- This file contains the SQL schema for migrating AjHog JSON files to Supabase
-- Based on: AjHogModel structure (Episodes -> Sections -> Subtitle Entries)
-- =====================================================
-- 
-- Structure:
-- L1: aj_episodes (Top-level parent: e.g., "Intro")
-- L2: aj_sections (Mid-level: Main, Vocab, MS, POV - each with its own audio)
-- L3: aj_subtitle_entries (Children of sections: transcript content)
-- Supporting: aj_vocabulary_items, aj_vocabulary_words, aj_quiz_items
-- =====================================================

-- =====================================================
-- STEP 1: Create AJ Episodes Table (L1 - Top-Level Parent)
-- =====================================================
-- This table stores the main episode wrapper (e.g., "Intro")
-- Each episode contains multiple sections
CREATE TABLE IF NOT EXISTS aj_episodes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    image TEXT, -- Nullable
    level_tag TEXT, -- Nullable: Primary CEFR level tag for filtering
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comment to table
COMMENT ON TABLE aj_episodes IS 'Top-level episodes (e.g., "Intro") containing multiple sections';

-- Create index on title for faster searches
CREATE INDEX IF NOT EXISTS idx_aj_episodes_title ON aj_episodes(title);
CREATE INDEX IF NOT EXISTS idx_aj_episodes_level_tag ON aj_episodes(level_tag);

-- =====================================================
-- STEP 2: Create AJ Sections Table (L2 - Mid-Level Parent)
-- =====================================================
-- This table stores the 3-4 sections for each episode
-- Each section has its own audio source and subtitle entries
CREATE TABLE IF NOT EXISTS aj_sections (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    episode_id UUID NOT NULL REFERENCES aj_episodes(id) ON DELETE CASCADE,
    title TEXT NOT NULL, -- e.g., "Main Story", "MS", "POV", "Vocab"
    audio_url TEXT, -- Nullable: URL to the audio file for this section
    order_index INTEGER NOT NULL DEFAULT 0, -- For sorting: 0, 1, 2, 3...
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comment to table
COMMENT ON TABLE aj_sections IS 'Sections within episodes (Main, Vocab, MS, POV) - each with its own audio';

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_aj_sections_episode_id ON aj_sections(episode_id);
CREATE INDEX IF NOT EXISTS idx_aj_sections_order_index ON aj_sections(episode_id, order_index);

-- =====================================================
-- STEP 3: Create AJ Subtitle Entries Table (L3 - Children of Sections)
-- =====================================================
-- This table stores the actual transcript content, populated from JSON files
-- Each subtitle entry belongs to one section
CREATE TABLE IF NOT EXISTS aj_subtitle_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    section_id UUID NOT NULL REFERENCES aj_sections(id) ON DELETE CASCADE,
    start_time TEXT NOT NULL, -- Format: "00:00:10,200"
    end_time TEXT NOT NULL,   -- Format: "00:00:16,000"
    english_line TEXT NOT NULL,
    arabic_translation TEXT, -- Nullable
    grammar_note TEXT, -- Nullable
    cultural_note TEXT, -- Nullable
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comment to table
COMMENT ON TABLE aj_subtitle_entries IS 'Individual subtitle lines with timing and translations for each section';

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_aj_subtitle_entries_section_id ON aj_subtitle_entries(section_id);

-- =====================================================
-- STEP 4: Create AJ Vocabulary Items Table
-- =====================================================
-- This table stores interactive words within a subtitle entry
-- These are vocabulary words associated with specific subtitle lines
CREATE TABLE IF NOT EXISTS aj_vocabulary_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    subtitle_id UUID NOT NULL REFERENCES aj_subtitle_entries(id) ON DELETE CASCADE,
    word TEXT NOT NULL,
    arabic TEXT NOT NULL,
    pronunciation TEXT, -- Format: "/ˈpɜːrpəs/"
    examples JSONB, -- Array of example strings: ["Example 1", "Example 2"]
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comment to table
COMMENT ON TABLE aj_vocabulary_items IS 'Interactive vocabulary words within subtitle entries';

-- Create indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_aj_vocabulary_items_subtitle_id ON aj_vocabulary_items(subtitle_id);
CREATE INDEX IF NOT EXISTS idx_aj_vocabulary_items_word ON aj_vocabulary_items(word);

-- =====================================================
-- STEP 5: Create AJ Vocabulary Words Table
-- =====================================================
-- This table stores the main word list/quiz for the whole episode
-- These are vocabulary words at the episode level (not tied to specific subtitles)
CREATE TABLE IF NOT EXISTS aj_vocabulary_words (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    episode_id UUID NOT NULL REFERENCES aj_episodes(id) ON DELETE CASCADE,
    arabic TEXT NOT NULL,
    english TEXT NOT NULL,
    example TEXT, -- Nullable: Example usage
    order_index INTEGER NOT NULL DEFAULT 0, -- To maintain the order
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comment to table
COMMENT ON TABLE aj_vocabulary_words IS 'Main vocabulary words list for each episode (quiz/word list)';

-- Create indexes
CREATE INDEX IF NOT EXISTS idx_aj_vocabulary_words_episode_id ON aj_vocabulary_words(episode_id);
CREATE INDEX IF NOT EXISTS idx_aj_vocabulary_words_order_index ON aj_vocabulary_words(episode_id, order_index);

-- =====================================================
-- STEP 6: Create AJ Quiz Items Table
-- =====================================================
-- This table stores the main quiz for the whole episode
-- Questions and answers are stored as arrays but kept synchronized
CREATE TABLE IF NOT EXISTS aj_quiz_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    episode_id UUID NOT NULL REFERENCES aj_episodes(id) ON DELETE CASCADE,
    questions JSONB NOT NULL, -- Array of question strings in Arabic
    answers JSONB NOT NULL,   -- Array of answer strings in English
    -- Ensure questions and answers arrays have the same length
    CONSTRAINT aj_quiz_items_length_check CHECK (
        jsonb_array_length(questions) = jsonb_array_length(answers)
    ),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(episode_id) -- One quiz per episode
);

-- Add comment to table
COMMENT ON TABLE aj_quiz_items IS 'Quiz questions and answers for each episode';

-- Create index
CREATE INDEX IF NOT EXISTS idx_aj_quiz_items_episode_id ON aj_quiz_items(episode_id);

-- =====================================================
-- STEP 7: Enable Row Level Security (RLS)
-- =====================================================
-- Enable RLS on all tables (adjust policies based on your needs)

ALTER TABLE aj_episodes ENABLE ROW LEVEL SECURITY;
ALTER TABLE aj_sections ENABLE ROW LEVEL SECURITY;
ALTER TABLE aj_subtitle_entries ENABLE ROW LEVEL SECURITY;
ALTER TABLE aj_vocabulary_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE aj_vocabulary_words ENABLE ROW LEVEL SECURITY;
ALTER TABLE aj_quiz_items ENABLE ROW LEVEL SECURITY;

-- Create policies that allow public read access (adjust based on your needs)
-- For development, you might want to allow all operations
-- For production, you should create more restrictive policies

-- Policy for aj_episodes (public read access)
CREATE POLICY "Allow public read access on aj_episodes"
    ON aj_episodes FOR SELECT
    USING (true);

-- Policy for aj_sections (public read access)
CREATE POLICY "Allow public read access on aj_sections"
    ON aj_sections FOR SELECT
    USING (true);

-- Policy for aj_subtitle_entries (public read access)
CREATE POLICY "Allow public read access on aj_subtitle_entries"
    ON aj_subtitle_entries FOR SELECT
    USING (true);

-- Policy for aj_vocabulary_items (public read access)
CREATE POLICY "Allow public read access on aj_vocabulary_items"
    ON aj_vocabulary_items FOR SELECT
    USING (true);

-- Policy for aj_vocabulary_words (public read access)
CREATE POLICY "Allow public read access on aj_vocabulary_words"
    ON aj_vocabulary_words FOR SELECT
    USING (true);

-- Policy for aj_quiz_items (public read access)
CREATE POLICY "Allow public read access on aj_quiz_items"
    ON aj_quiz_items FOR SELECT
    USING (true);

-- =====================================================
-- STEP 8: Create Helper Views (Optional but Recommended)
-- =====================================================

-- View to get episodes with their section count
CREATE OR REPLACE VIEW aj_episodes_with_stats AS
SELECT 
    ae.id,
    ae.title,
    ae.image,
    ae.level_tag,
    ae.created_at,
    COUNT(DISTINCT asec.id) as section_count,
    COUNT(DISTINCT avw.id) as vocabulary_words_count,
    COUNT(DISTINCT aqi.id) as has_quiz
FROM aj_episodes ae
LEFT JOIN aj_sections asec ON asec.episode_id = ae.id
LEFT JOIN aj_vocabulary_words avw ON avw.episode_id = ae.id
LEFT JOIN aj_quiz_items aqi ON aqi.episode_id = ae.id
GROUP BY ae.id, ae.title, ae.image, ae.level_tag, ae.created_at;

-- View to get sections with their subtitle count
CREATE OR REPLACE VIEW aj_sections_with_stats AS
SELECT 
    asec.id,
    asec.episode_id,
    asec.title,
    asec.audio_url,
    asec.order_index,
    asec.created_at,
    COUNT(DISTINCT ase.id) as subtitle_count
FROM aj_sections asec
LEFT JOIN aj_subtitle_entries ase ON ase.section_id = asec.id
GROUP BY asec.id, asec.episode_id, asec.title, asec.audio_url, asec.order_index, asec.created_at;

-- View to get subtitle entries with their vocabulary
CREATE OR REPLACE VIEW aj_subtitle_entries_with_vocabulary AS
SELECT 
    ase.id,
    ase.section_id,
    ase.start_time,
    ase.end_time,
    ase.english_line,
    ase.arabic_translation,
    ase.grammar_note,
    ase.cultural_note,
    ase.created_at,
    COALESCE(
        jsonb_agg(
            jsonb_build_object(
                'id', avi.id,
                'word', avi.word,
                'arabic', avi.arabic,
                'pronunciation', avi.pronunciation,
                'examples', avi.examples
            )
        ) FILTER (WHERE avi.id IS NOT NULL),
        '[]'::jsonb
    ) as vocabulary
FROM aj_subtitle_entries ase
LEFT JOIN aj_vocabulary_items avi ON avi.subtitle_id = ase.id
GROUP BY ase.id, ase.section_id, ase.start_time, ase.end_time, 
         ase.english_line, ase.arabic_translation, ase.grammar_note, 
         ase.cultural_note, ase.created_at;

-- =====================================================
-- END OF SCHEMA
-- =====================================================


