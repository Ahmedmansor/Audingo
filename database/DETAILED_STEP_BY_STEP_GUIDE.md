# Detailed Step-by-Step Guide: Creating Supabase Tables

This guide walks you through creating the database tables in Supabase for the Audingo education app, step by step.

---

## Part 1: Setting Up Your Supabase Project

### Step 1.1: Create/Login to Supabase Account
1. Go to https://supabase.com
2. Sign up or log in to your account
3. Click **"New Project"** or select an existing project

### Step 1.2: Access SQL Editor
1. In your Supabase dashboard, click **"SQL Editor"** in the left sidebar
2. Click **"New Query"** button (top right)
3. You should see a blank SQL editor

---

## Part 2: Creating the Tables (Quick Method)

### Step 2.1: Run the Complete Schema Script
1. Open the file `database/supabase_schema.sql` in your project
2. Copy **ALL** the contents (Ctrl+A, Ctrl+C)
3. Paste it into the Supabase SQL Editor
4. Click **"Run"** button (or press Ctrl+Enter)
5. Wait for execution (should take a few seconds)
6. You should see: **"Success. No rows returned."**

**✅ If you see this message, all tables were created successfully!**

---

## Part 3: Creating the Tables (Manual Method)

If you prefer to create tables manually or want to understand each step:

### Step 3.1: Create Education Items Table

In SQL Editor, paste and run:

```sql
CREATE TABLE IF NOT EXISTS education_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    image TEXT NOT NULL,
    song_url TEXT NOT NULL,
    video_id TEXT,
    level JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

COMMENT ON TABLE education_items IS 'Main table for education items (songs/lessons)';
CREATE INDEX IF NOT EXISTS idx_education_items_title ON education_items(title);
```

**Expected Result:** ✅ Success

---

### Step 3.2: Create Subtitle Entries Table

Paste and run:

```sql
CREATE TABLE IF NOT EXISTS subtitle_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    education_item_id UUID NOT NULL REFERENCES education_items(id) ON DELETE CASCADE,
    start_time TEXT NOT NULL,
    end_time TEXT NOT NULL,
    english_line TEXT NOT NULL,
    arabic_translation TEXT,
    grammar_note TEXT,
    cultural_note TEXT,
    order_index INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

COMMENT ON TABLE subtitle_entries IS 'Individual subtitle lines with timing and translations';
CREATE INDEX IF NOT EXISTS idx_subtitle_entries_education_item_id ON subtitle_entries(education_item_id);
CREATE INDEX IF NOT EXISTS idx_subtitle_entries_order_index ON subtitle_entries(education_item_id, order_index);
```

**Expected Result:** ✅ Success

---

### Step 3.3: Create Vocabulary Items Table

Paste and run:

```sql
CREATE TABLE IF NOT EXISTS vocabulary_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    subtitle_id UUID NOT NULL REFERENCES subtitle_entries(id) ON DELETE CASCADE,
    word TEXT NOT NULL,
    arabic TEXT NOT NULL,
    pronunciation TEXT,
    examples JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

COMMENT ON TABLE vocabulary_items IS 'Vocabulary words associated with subtitle entries';
CREATE INDEX IF NOT EXISTS idx_vocabulary_items_subtitle_id ON vocabulary_items(subtitle_id);
CREATE INDEX IF NOT EXISTS idx_vocabulary_items_word ON vocabulary_items(word);
```

**Expected Result:** ✅ Success

---

### Step 3.4: Create Vocabulary Words Table

Paste and run:

```sql
CREATE TABLE IF NOT EXISTS vocabulary_words (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    education_item_id UUID NOT NULL REFERENCES education_items(id) ON DELETE CASCADE,
    arabic TEXT NOT NULL,
    english TEXT NOT NULL,
    example TEXT,
    order_index INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

COMMENT ON TABLE vocabulary_words IS 'Main vocabulary words list for each education item';
CREATE INDEX IF NOT EXISTS idx_vocabulary_words_education_item_id ON vocabulary_words(education_item_id);
CREATE INDEX IF NOT EXISTS idx_vocabulary_words_order_index ON vocabulary_words(education_item_id, order_index);
```

**Expected Result:** ✅ Success

---

### Step 3.5: Create Quiz Items Table

Paste and run:

```sql
CREATE TABLE IF NOT EXISTS quiz_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    education_item_id UUID NOT NULL REFERENCES education_items(id) ON DELETE CASCADE,
    questions JSONB NOT NULL,
    answers JSONB NOT NULL,
    CONSTRAINT quiz_items_length_check CHECK (
        jsonb_array_length(questions) = jsonb_array_length(answers)
    ),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(education_item_id)
);

COMMENT ON TABLE quiz_items IS 'Quiz questions and answers for each education item';
CREATE INDEX IF NOT EXISTS idx_quiz_items_education_item_id ON quiz_items(education_item_id);
```

**Expected Result:** ✅ Success

---

### Step 3.6: Create Updated At Trigger Function

Paste and run:

```sql
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

**Expected Result:** ✅ Success

---

### Step 3.7: Create Triggers for All Tables

Paste and run:

```sql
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
```

**Expected Result:** ✅ Success (5 triggers created)

---

### Step 3.8: Enable Row Level Security (RLS)

Paste and run:

```sql
ALTER TABLE education_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE subtitle_entries ENABLE ROW LEVEL SECURITY;
ALTER TABLE vocabulary_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE vocabulary_words ENABLE ROW LEVEL SECURITY;
ALTER TABLE quiz_items ENABLE ROW LEVEL SECURITY;
```

**Expected Result:** ✅ Success

---

### Step 3.9: Create RLS Policies (Public Read Access)

Paste and run:

```sql
CREATE POLICY "Allow public read access on education_items"
    ON education_items FOR SELECT
    USING (true);

CREATE POLICY "Allow public read access on subtitle_entries"
    ON subtitle_entries FOR SELECT
    USING (true);

CREATE POLICY "Allow public read access on vocabulary_items"
    ON vocabulary_items FOR SELECT
    USING (true);

CREATE POLICY "Allow public read access on vocabulary_words"
    ON vocabulary_words FOR SELECT
    USING (true);

CREATE POLICY "Allow public read access on quiz_items"
    ON quiz_items FOR SELECT
    USING (true);
```

**Expected Result:** ✅ Success (5 policies created)

---

## Part 4: Verifying Tables Were Created

### Step 4.1: Check Tables in Table Editor

1. Click **"Table Editor"** in the left sidebar
2. You should see 5 tables:
   - ✅ `education_items`
   - ✅ `subtitle_entries`
   - ✅ `vocabulary_items`
   - ✅ `vocabulary_words`
   - ✅ `quiz_items`

### Step 4.2: Verify Table Structure

Click on each table to see its columns. For example, click on `education_items`:

**Expected Columns:**
- `id` (uuid, primary key)
- `title` (text)
- `image` (text)
- `song_url` (text)
- `video_id` (text, nullable)
- `level` (jsonb)
- `created_at` (timestamptz)
- `updated_at` (timestamptz)

### Step 4.3: Run Verification Query

In SQL Editor, run:

```sql
SELECT 
    table_name,
    COUNT(*) as column_count
FROM information_schema.columns
WHERE table_schema = 'public'
    AND table_name IN (
        'education_items',
        'subtitle_entries',
        'vocabulary_items',
        'vocabulary_words',
        'quiz_items'
    )
GROUP BY table_name
ORDER BY table_name;
```

**Expected Result:**
```
education_items      | 8
subtitle_entries     | 11
vocabulary_items     | 8
vocabulary_words     | 8
quiz_items           | 6
```

### Step 4.4: Check Foreign Keys

Run:

```sql
SELECT
    tc.table_name, 
    kcu.column_name, 
    ccu.table_name AS foreign_table_name,
    ccu.column_name AS foreign_column_name 
FROM information_schema.table_constraints AS tc 
JOIN information_schema.key_column_usage AS kcu
  ON tc.constraint_name = kcu.constraint_name
JOIN information_schema.constraint_column_usage AS ccu
  ON ccu.constraint_name = tc.constraint_name
WHERE tc.constraint_type = 'FOREIGN KEY'
    AND tc.table_schema = 'public'
ORDER BY tc.table_name;
```

**Expected Result:** Should show foreign key relationships:
- `subtitle_entries.education_item_id` → `education_items.id`
- `vocabulary_items.subtitle_id` → `subtitle_entries.id`
- `vocabulary_words.education_item_id` → `education_items.id`
- `quiz_items.education_item_id` → `education_items.id`

---

## Part 5: Understanding the Schema

### Table Relationships Diagram

```
┌─────────────────────┐
│  education_items     │
│  (Main Songs/Lessons)│
└──────────┬──────────┘
           │
           ├─────────────────┐
           │                 │
           ▼                 ▼
┌─────────────────────┐  ┌─────────────────────┐
│  subtitle_entries   │  │  vocabulary_words    │
│  (Subtitle Lines)   │  │  (Main Vocab List)   │
└──────────┬──────────┘  └─────────────────────┘
           │
           ▼
┌─────────────────────┐
│  vocabulary_items    │
│  (Vocab per Subtitle)│
└─────────────────────┘

┌─────────────────────┐
│  quiz_items          │
│  (Questions/Answers) │
└─────────────────────┘
```

### Data Flow

1. **Education Item** = One song/lesson (e.g., "Heartstrings and Goodbyes")
2. **Subtitle Entries** = Individual subtitle lines with timing
3. **Vocabulary Items** = Vocabulary words for each subtitle line
4. **Vocabulary Words** = Main vocabulary list for the entire education item
5. **Quiz Items** = Questions and answers for quizzes

---

## Part 6: Testing the Schema

### Step 6.1: Insert Test Data

Run this to insert a test education item:

```sql
INSERT INTO education_items (
    title,
    image,
    song_url,
    video_id,
    level
) VALUES (
    'Test Song',
    'assets/images/test.jpg',
    'https://example.com/song.mp3',
    NULL,
    '{"A1": "10%", "A2": "20%"}'::jsonb
) RETURNING id;
```

**Expected Result:** Returns a UUID (e.g., `a1b2c3d4-e5f6-7890-abcd-ef1234567890`)

### Step 6.2: Insert Test Subtitle

Replace `YOUR_EDUCATION_ITEM_ID` with the UUID from Step 6.1:

```sql
INSERT INTO subtitle_entries (
    education_item_id,
    start_time,
    end_time,
    english_line,
    arabic_translation,
    order_index
) VALUES (
    'YOUR_EDUCATION_ITEM_ID'::uuid,
    '00:00:10,200',
    '00:00:16,000',
    'Test subtitle line',
    'ترجمة عربية',
    0
) RETURNING id;
```

**Expected Result:** Returns a UUID for the subtitle entry

### Step 6.3: Query Test Data

```sql
SELECT 
    ei.title,
    COUNT(se.id) as subtitle_count
FROM education_items ei
LEFT JOIN subtitle_entries se ON se.education_item_id = ei.id
WHERE ei.title = 'Test Song'
GROUP BY ei.id, ei.title;
```

**Expected Result:** Should show the test song with subtitle count

### Step 6.4: Clean Up Test Data (Optional)

```sql
DELETE FROM education_items WHERE title = 'Test Song';
```

---

## Part 7: Common Issues and Solutions

### Issue 1: "relation already exists"

**Problem:** Table already exists

**Solution:**
```sql
DROP TABLE IF EXISTS quiz_items CASCADE;
DROP TABLE IF EXISTS vocabulary_words CASCADE;
DROP TABLE IF EXISTS vocabulary_items CASCADE;
DROP TABLE IF EXISTS subtitle_entries CASCADE;
DROP TABLE IF EXISTS education_items CASCADE;
```
Then re-run the schema creation script.

### Issue 2: "permission denied"

**Problem:** RLS policies are blocking access

**Solution:** Check that you ran the RLS policy creation steps (Step 3.9)

### Issue 3: "foreign key constraint fails"

**Problem:** Trying to insert child record before parent

**Solution:** Always insert in this order:
1. `education_items` first
2. Then `subtitle_entries` and `vocabulary_words`
3. Then `vocabulary_items`
4. Finally `quiz_items`

### Issue 4: "invalid input syntax for type jsonb"

**Problem:** JSON format is incorrect

**Solution:** Ensure JSON is properly formatted:
```sql
'{"A1": "5%", "A2": "10%"}'::jsonb
```

---

## Part 8: Next Steps

After creating the tables:

1. ✅ **Tables Created** - You're done with this guide!
2. 📊 **Migrate Data** - Use migration script to populate from JSON
3. 💻 **Update Flutter Code** - Implement clean architecture layers
4. 🔒 **Security** - Review and update RLS policies for production

---

## Summary Checklist

- [ ] Supabase project created
- [ ] SQL Editor opened
- [ ] Schema script executed (or manual steps completed)
- [ ] Tables verified in Table Editor
- [ ] Foreign keys verified
- [ ] RLS policies created
- [ ] Test data inserted and verified
- [ ] Ready for data migration

---

**🎉 Congratulations!** Your Supabase database tables are now ready!

