# Database Schema Reference

Quick reference guide for the Supabase database schema.

---

## Table: `education_items`

**Purpose:** Main table for education items (songs/lessons)

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `title` | TEXT | NO | Title of the education item |
| `image` | TEXT | NO | Image path/URL |
| `song_url` | TEXT | NO | URL to the audio file |
| `video_id` | TEXT | YES | Video ID (if applicable) |
| `level` | JSONB | YES | Level distribution: `{"A1": "5%", "A2": "10%", ...}` |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |
| `updated_at` | TIMESTAMPTZ | NO | Auto-updated on update |

**Indexes:**
- `idx_education_items_title` on `title`

**Example:**
```json
{
  "id": "uuid-here",
  "title": "Heartstrings and Goodbyes",
  "image": "assets/images/Heartstrings and Goodbyes.jpg",
  "song_url": "https://drive.google.com/uc?export=download&id=...",
  "video_id": null,
  "level": {"A1": "5%", "A2": "10%", "B1": "20%", "B2": "30%", "C1": "25%", "C2": "10%"}
}
```

---

## Table: `subtitle_entries`

**Purpose:** Individual subtitle lines with timing information

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `education_item_id` | UUID | NO | Foreign key → `education_items.id` |
| `start_time` | TEXT | NO | Start time: `"00:00:10,200"` |
| `end_time` | TEXT | NO | End time: `"00:00:16,000"` |
| `english_line` | TEXT | NO | English subtitle text |
| `arabic_translation` | TEXT | YES | Arabic translation |
| `grammar_note` | TEXT | YES | Grammar explanation |
| `cultural_note` | TEXT | YES | Cultural context note |
| `order_index` | INTEGER | NO | Order in sequence (0, 1, 2, ...) |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |
| `updated_at` | TIMESTAMPTZ | NO | Auto-updated on update |

**Indexes:**
- `idx_subtitle_entries_education_item_id` on `education_item_id`
- `idx_subtitle_entries_order_index` on `(education_item_id, order_index)`

**Foreign Keys:**
- `education_item_id` → `education_items.id` (CASCADE DELETE)

**Example:**
```json
{
  "id": "uuid-here",
  "education_item_id": "uuid-here",
  "start_time": "00:00:10,200",
  "end_time": "00:00:16,000",
  "english_line": "you did it on purpose I can see it in your eye.",
  "arabic_translation": "لقد فعلت ذلك عن قصد، أستطيع أن أرى ذلك في عينيك.",
  "grammar_note": "استخدام زمن الماضي البسيط...",
  "cultural_note": "عبارة 'on purpose'...",
  "order_index": 0
}
```

---

## Table: `vocabulary_items`

**Purpose:** Vocabulary words associated with each subtitle entry

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `subtitle_id` | UUID | NO | Foreign key → `subtitle_entries.id` |
| `word` | TEXT | NO | English word |
| `arabic` | TEXT | NO | Arabic translation |
| `pronunciation` | TEXT | YES | Pronunciation: `"/ˈpɜːrpəs/"` |
| `examples` | JSONB | YES | Array of example strings |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |
| `updated_at` | TIMESTAMPTZ | NO | Auto-updated on update |

**Indexes:**
- `idx_vocabulary_items_subtitle_id` on `subtitle_id`
- `idx_vocabulary_items_word` on `word`

**Foreign Keys:**
- `subtitle_id` → `subtitle_entries.id` (CASCADE DELETE)

**Example:**
```json
{
  "id": "uuid-here",
  "subtitle_id": "uuid-here",
  "word": "purpose",
  "arabic": "قصد / غرض",
  "pronunciation": "/ˈpɜːrpəs/",
  "examples": [
    "What is the purpose of your visit?",
    "He claims he broke it by accident, but I know he did it on purpose."
  ]
}
```

---

## Table: `vocabulary_words`

**Purpose:** Main vocabulary words list for each education item

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `education_item_id` | UUID | NO | Foreign key → `education_items.id` |
| `arabic` | TEXT | NO | Arabic word |
| `english` | TEXT | NO | English translation |
| `example` | TEXT | YES | Example sentence |
| `order_index` | INTEGER | NO | Order in list (0, 1, 2, ...) |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |
| `updated_at` | TIMESTAMPTZ | NO | Auto-updated on update |

**Indexes:**
- `idx_vocabulary_words_education_item_id` on `education_item_id`
- `idx_vocabulary_words_order_index` on `(education_item_id, order_index)`

**Foreign Keys:**
- `education_item_id` → `education_items.id` (CASCADE DELETE)

**Example:**
```json
{
  "id": "uuid-here",
  "education_item_id": "uuid-here",
  "arabic": "لقد فعلت ذلك عمدا",
  "english": "You did it on purpose",
  "example": "If I didn't know better, I would say you did it on purpose.",
  "order_index": 0
}
```

---

## Table: `quiz_items`

**Purpose:** Quiz questions and answers for each education item

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `education_item_id` | UUID | NO | Foreign key → `education_items.id` |
| `questions` | JSONB | NO | Array of question strings (Arabic) |
| `answers` | JSONB | NO | Array of answer strings (English) |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |
| `updated_at` | TIMESTAMPTZ | NO | Auto-updated on update |

**Indexes:**
- `idx_quiz_items_education_item_id` on `education_item_id`

**Foreign Keys:**
- `education_item_id` → `education_items.id` (CASCADE DELETE)

**Constraints:**
- `quiz_items_length_check`: Ensures `questions` and `answers` arrays have same length
- `UNIQUE(education_item_id)`: One quiz per education item

**Example:**
```json
{
  "id": "uuid-here",
  "education_item_id": "uuid-here",
  "questions": [
    "لقد فعلت ذلك عمدا",
    "عواقب",
    "حقيقية"
  ],
  "answers": [
    "You did it on purpose",
    "consequences",
    "Bona fide"
  ]
}
```

---

## Relationships Diagram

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

---

## Common Queries

### Get all education items
```sql
SELECT * FROM education_items;
```

### Get subtitle entries for an education item
```sql
SELECT * FROM subtitle_entries
WHERE education_item_id = 'uuid-here'
ORDER BY order_index;
```

### Get vocabulary items for a subtitle
```sql
SELECT * FROM vocabulary_items
WHERE subtitle_id = 'uuid-here';
```

### Get all vocabulary words for an education item
```sql
SELECT * FROM vocabulary_words
WHERE education_item_id = 'uuid-here'
ORDER BY order_index;
```

### Get quiz for an education item
```sql
SELECT * FROM quiz_items
WHERE education_item_id = 'uuid-here';
```

### Get education item with all related data
```sql
SELECT 
    ei.*,
    jsonb_agg(DISTINCT jsonb_build_object(
        'id', se.id,
        'start_time', se.start_time,
        'end_time', se.end_time,
        'english_line', se.english_line,
        'arabic_translation', se.arabic_translation
    )) as subtitles
FROM education_items ei
LEFT JOIN subtitle_entries se ON se.education_item_id = ei.id
WHERE ei.id = 'uuid-here'
GROUP BY ei.id;
```

---

## Data Types Reference

- **UUID**: Universally Unique Identifier (e.g., `a1b2c3d4-e5f6-7890-abcd-ef1234567890`)
- **TEXT**: Variable-length string (no length limit)
- **JSONB**: Binary JSON data (efficient for queries)
- **INTEGER**: Signed 4-byte integer
- **TIMESTAMPTZ**: Timestamp with timezone

---

## Indexes Summary

All indexes are created automatically:

1. `idx_education_items_title` - Fast title searches
2. `idx_subtitle_entries_education_item_id` - Fast subtitle lookups
3. `idx_subtitle_entries_order_index` - Maintain subtitle order
4. `idx_vocabulary_items_subtitle_id` - Fast vocab lookups per subtitle
5. `idx_vocabulary_items_word` - Fast word searches
6. `idx_vocabulary_words_education_item_id` - Fast vocab word lookups
7. `idx_vocabulary_words_order_index` - Maintain vocab order
8. `idx_quiz_items_education_item_id` - Fast quiz lookups

---

## Triggers

**Auto-update `updated_at` timestamp:**
- Triggered on `UPDATE` for all tables
- Function: `update_updated_at_column()`

---

## Row Level Security (RLS)

All tables have RLS enabled with public read access policies:
- `Allow public read access on education_items`
- `Allow public read access on subtitle_entries`
- `Allow public read access on vocabulary_items`
- `Allow public read access on vocabulary_words`
- `Allow public read access on quiz_items`

**⚠️ For production:** Update policies to require authentication and restrict writes.

---

## Views (Optional)

### `education_items_with_stats`

View with statistics:
```sql
SELECT * FROM education_items_with_stats;
```

### `subtitle_entries_with_vocabulary`

View with vocabulary included:
```sql
SELECT * FROM subtitle_entries_with_vocabulary
WHERE education_item_id = 'uuid-here';
```

---

**Last Updated:** 2024

