# Supabase Database Setup Guide

This guide will walk you through creating the database tables in Supabase for the Audingo education app, replacing the JSON file system with a proper database.

## Prerequisites

1. A Supabase account (sign up at https://supabase.com)
2. A Supabase project created
3. Access to your Supabase project's SQL Editor

---

## Step-by-Step Instructions

### Step 1: Access Supabase SQL Editor

1. Log in to your Supabase dashboard
2. Select your project
3. Navigate to **SQL Editor** in the left sidebar
4. Click **New Query** to create a new SQL script

### Step 2: Create the Database Schema

1. Copy the entire contents of `database/supabase_schema.sql`
2. Paste it into the SQL Editor
3. Click **Run** (or press `Ctrl+Enter` / `Cmd+Enter`)
4. Wait for the execution to complete (you should see "Success. No rows returned")

This will create:
- `education_items` table (main songs/lessons)
- `subtitle_entries` table (subtitle lines with timing)
- `vocabulary_items` table (vocabulary for each subtitle)
- `vocabulary_words` table (main vocabulary list per item)
- `quiz_items` table (questions and answers)
- All necessary indexes, triggers, and RLS policies

### Step 3: Verify Tables Were Created

1. In Supabase dashboard, go to **Table Editor** in the left sidebar
2. You should see 5 new tables:
   - `education_items`
   - `subtitle_entries`
   - `vocabulary_items`
   - `vocabulary_words`
   - `quiz_items`

### Step 4: Verify Table Structure

Click on each table to verify the columns:

#### `education_items` table should have:
- `id` (uuid, primary key)
- `title` (text)
- `image` (text)
- `song_url` (text)
- `video_id` (text, nullable)
- `level` (jsonb)
- `created_at` (timestamp)
- `updated_at` (timestamp)

#### `subtitle_entries` table should have:
- `id` (uuid, primary key)
- `education_item_id` (uuid, foreign key)
- `start_time` (text)
- `end_time` (text)
- `english_line` (text)
- `arabic_translation` (text, nullable)
- `grammar_note` (text, nullable)
- `cultural_note` (text, nullable)
- `order_index` (integer)
- `created_at` (timestamp)
- `updated_at` (timestamp)

#### `vocabulary_items` table should have:
- `id` (uuid, primary key)
- `subtitle_id` (uuid, foreign key)
- `word` (text)
- `arabic` (text)
- `pronunciation` (text, nullable)
- `examples` (jsonb)
- `created_at` (timestamp)
- `updated_at` (timestamp)

#### `vocabulary_words` table should have:
- `id` (uuid, primary key)
- `education_item_id` (uuid, foreign key)
- `arabic` (text)
- `english` (text)
- `example` (text, nullable)
- `order_index` (integer)
- `created_at` (timestamp)
- `updated_at` (timestamp)

#### `quiz_items` table should have:
- `id` (uuid, primary key)
- `education_item_id` (uuid, foreign key)
- `questions` (jsonb)
- `answers` (jsonb)
- `created_at` (timestamp)
- `updated_at` (timestamp)

### Step 5: Test the Schema (Optional)

Run this query in the SQL Editor to verify everything works:

```sql
-- Test query to check table structure
SELECT 
    table_name,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
    AND table_name IN (
        'education_items',
        'subtitle_entries',
        'vocabulary_items',
        'vocabulary_words',
        'quiz_items'
    )
ORDER BY table_name, ordinal_position;
```

### Step 6: Insert Sample Data (Optional)

If you want to test with sample data, you can use the migration script provided in `database/migrate_json_to_supabase.sql` (will be created separately).

---

## Database Schema Overview

### Table Relationships

```
education_items (1) ──── (many) subtitle_entries
                         │
                         └─── (many) vocabulary_items

education_items (1) ──── (many) vocabulary_words

education_items (1) ──── (1) quiz_items
```

### Key Features

1. **Foreign Keys**: All relationships use foreign keys with CASCADE delete
2. **Indexes**: Created for frequently queried columns
3. **Timestamps**: Automatic `created_at` and `updated_at` tracking
4. **RLS Policies**: Row Level Security enabled with public read access
5. **Triggers**: Automatic `updated_at` timestamp updates

---

## Next Steps

After creating the tables:

1. **Migrate Data**: Use the migration script to populate data from JSON files
2. **Update Flutter Code**: Implement clean architecture layers:
   - Domain layer (entities, use cases)
   - Data layer (repositories, data sources)
   - Presentation layer (already exists)

---

## Troubleshooting

### Error: "relation already exists"
- The table already exists. Drop it first or use `CREATE TABLE IF NOT EXISTS`

### Error: "permission denied"
- Check your RLS policies
- Ensure you have the correct permissions

### Error: "foreign key constraint fails"
- Make sure parent records exist before inserting child records
- Insert in this order: education_items → subtitle_entries/vocabulary_words → vocabulary_items

---

## Security Notes

1. **RLS Policies**: Currently set to allow public read access. For production:
   - Create authenticated user policies
   - Restrict write operations to admins only
   - Add proper authentication checks

2. **API Keys**: Never commit your Supabase API keys to version control
   - Use environment variables
   - Use Flutter's `flutter_dotenv` package

---

## Support

If you encounter any issues:
1. Check Supabase logs in the dashboard
2. Verify all foreign key relationships
3. Ensure data types match the schema
4. Check RLS policies if you get permission errors

