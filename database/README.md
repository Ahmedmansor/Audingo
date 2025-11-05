# Database Migration Guide

This directory contains all the files needed to migrate from JSON files to Supabase database for the Audingo education app.

## 📁 Files in This Directory

1. **`supabase_schema.sql`** - Complete SQL schema for creating all tables
2. **`SUPABASE_SETUP_GUIDE.md`** - Quick setup guide
3. **`DETAILED_STEP_BY_STEP_GUIDE.md`** - Detailed step-by-step instructions
4. **`migrate_json_to_supabase.sql`** - SQL template for data migration
5. **`migrate_json_data.py`** - Python script for automated data migration
6. **`README.md`** - This file

---

## 🚀 Quick Start

### Option 1: Quick Setup (Recommended)

1. **Create Tables in Supabase:**
   - Open Supabase SQL Editor
   - Copy and paste contents of `supabase_schema.sql`
   - Click "Run"
   - ✅ Done!

2. **Migrate Data:**
   - Use `migrate_json_data.py` script (see below)

### Option 2: Manual Setup

Follow the detailed guide in `DETAILED_STEP_BY_STEP_GUIDE.md`

---

## 📊 Database Schema Overview

### Tables Created

1. **`education_items`** - Main songs/lessons
   - Stores title, image, song URL, video ID, level distribution

2. **`subtitle_entries`** - Individual subtitle lines
   - Stores timing, English text, Arabic translation, grammar/cultural notes

3. **`vocabulary_items`** - Vocabulary per subtitle
   - Stores word, Arabic, pronunciation, examples for each subtitle line

4. **`vocabulary_words`** - Main vocabulary list
   - Stores the main vocabulary words for each education item

5. **`quiz_items`** - Quiz questions and answers
   - Stores questions (Arabic) and answers (English) as JSONB arrays

### Relationships

```
education_items (1) ──── (many) subtitle_entries
                         │
                         └─── (many) vocabulary_items

education_items (1) ──── (many) vocabulary_words

education_items (1) ──── (1) quiz_items
```

---

## 🔧 Migration Steps

### Step 1: Create Tables

**Using SQL Script:**
1. Open Supabase Dashboard → SQL Editor
2. Copy `supabase_schema.sql` content
3. Paste and run

**Using Manual Steps:**
Follow `DETAILED_STEP_BY_STEP_GUIDE.md`

### Step 2: Migrate Data

**Option A: Using Python Script (Recommended)**

1. Install dependencies:
   ```bash
   pip install supabase python-dotenv
   ```

2. Create `.env` file:
   ```
   SUPABASE_URL=your_supabase_project_url
   SUPABASE_KEY=your_supabase_anon_key
   ```

3. Run script:
   ```bash
   python database/migrate_json_data.py
   ```

**Option B: Using SQL Script**

1. Edit `migrate_json_to_supabase.sql` with your data
2. Run in Supabase SQL Editor

**Option C: Manual Insert**

Insert data manually through Supabase Table Editor or API

---

## 📖 Documentation

### For Quick Start
→ Read `SUPABASE_SETUP_GUIDE.md`

### For Detailed Instructions
→ Read `DETAILED_STEP_BY_STEP_GUIDE.md`

### For Understanding Schema
→ Read comments in `supabase_schema.sql`

---

## ✅ Verification

After creating tables, verify with:

```sql
-- Check all tables exist
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name IN (
    'education_items',
    'subtitle_entries',
    'vocabulary_items',
    'vocabulary_words',
    'quiz_items'
);

-- Check data was inserted
SELECT COUNT(*) FROM education_items;
SELECT COUNT(*) FROM subtitle_entries;
SELECT COUNT(*) FROM vocabulary_items;
SELECT COUNT(*) FROM vocabulary_words;
SELECT COUNT(*) FROM quiz_items;
```

---

## 🔒 Security Notes

1. **Row Level Security (RLS)** is enabled on all tables
2. **Public read access** is currently allowed (for development)
3. **For production**, update RLS policies to:
   - Require authentication for reads
   - Restrict writes to admins only
   - Add proper user-based access control

4. **API Keys**:
   - Never commit `.env` file to version control
   - Use environment variables
   - Rotate keys regularly

---

## 🐛 Troubleshooting

### Tables Already Exist
```sql
DROP TABLE IF EXISTS quiz_items CASCADE;
DROP TABLE IF EXISTS vocabulary_words CASCADE;
DROP TABLE IF EXISTS vocabulary_items CASCADE;
DROP TABLE IF EXISTS subtitle_entries CASCADE;
DROP TABLE IF EXISTS education_items CASCADE;
```
Then re-run schema creation.

### Permission Denied
- Check RLS policies are created
- Verify Supabase API key has correct permissions
- Check table ownership

### Foreign Key Errors
- Ensure parent records exist before inserting children
- Insert in order: `education_items` → `subtitle_entries` → `vocabulary_items`

### JSONB Format Errors
- Ensure JSON is properly formatted
- Use `::jsonb` cast in SQL
- Validate JSON structure before inserting

---

## 📝 Next Steps After Migration

1. ✅ **Tables Created** - Database schema ready
2. 📊 **Data Migrated** - JSON data in Supabase
3. 💻 **Update Flutter Code**:
   - Implement domain layer (entities, use cases)
   - Implement data layer (repositories, data sources)
   - Update presentation layer to use new data source
4. 🧪 **Test** - Verify app works with Supabase
5. 🔒 **Security** - Update RLS policies for production

---

## 📚 Related Files

- `lib/modules/home/domain/entity/education_item_model.dart` - Current model
- `lib/modules/listen/domain/models/subtitle.dart` - Subtitle model
- `lib/modules/listen/domain/models/vocabulary.dart` - Vocabulary model
- `assets/srts/Heartstrings and Goodbyes.json` - Source JSON file

---

## 🆘 Support

If you encounter issues:
1. Check Supabase dashboard logs
2. Verify table structure matches schema
3. Check foreign key relationships
4. Review RLS policies
5. Test with sample data first

---

## 📄 License

This migration guide is part of the Audingo project.

---

**Last Updated:** 2024

