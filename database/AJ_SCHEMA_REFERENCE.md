# AjHog Database Schema Reference

Quick reference guide for the Supabase database schema for AjHog Model (3-tier structure).

---

## Overview

The AjHog model uses a **3-tier hierarchy**:
- **L1**: `aj_episodes` (Top-level parent: e.g., "Intro")
- **L2**: `aj_sections` (Mid-level: Main, Vocab, MS, POV - each with its own audio)
- **L3**: `aj_subtitle_entries` (Children of sections: transcript content)

This is fundamentally different from the `education_items` model (2-tier: Item → Subtitle Entries).

---

## Table: `aj_episodes`

**Purpose:** Top-level episodes (e.g., "Intro") containing multiple sections

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `title` | TEXT | NO | Title of the episode (e.g., "Intro") |
| `image` | TEXT | YES | Image path/URL |
| `level_tag` | TEXT | YES | Primary CEFR level tag for filtering (e.g., "A1", "A2") |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |

**Indexes:**
- `idx_aj_episodes_title` on `title`
- `idx_aj_episodes_level_tag` on `level_tag`

**Example:**
```json
{
  "id": "uuid-here",
  "title": "Intro",
  "image": "assets/images/intro.jpg",
  "level_tag": "A1",
  "created_at": "2024-01-01T00:00:00Z"
}
```

---

## Table: `aj_sections`

**Purpose:** Sections within episodes (Main, Vocab, MS, POV) - each with its own audio

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `episode_id` | UUID | NO | Foreign key → `aj_episodes.id` |
| `title` | TEXT | NO | Section title (e.g., "Main Story", "MS", "POV", "Vocab") |
| `audio_url` | TEXT | YES | URL to the audio file for this section |
| `order_index` | INTEGER | NO | Order in sequence (0, 1, 2, 3...) |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |

**Indexes:**
- `idx_aj_sections_episode_id` on `episode_id`
- `idx_aj_sections_order_index` on `(episode_id, order_index)`

**Foreign Keys:**
- `episode_id` → `aj_episodes.id` (CASCADE DELETE)

**Example:**
```json
{
  "id": "uuid-here",
  "episode_id": "uuid-here",
  "title": "Main Story",
  "audio_url": "https://drive.google.com/uc?export=download&id=...",
  "order_index": 0,
  "created_at": "2024-01-01T00:00:00Z"
}
```

---

## Table: `aj_subtitle_entries`

**Purpose:** Individual subtitle lines with timing and translations for each section

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `section_id` | UUID | NO | Foreign key → `aj_sections.id` |
| `start_time` | TEXT | NO | Start time: `"00:00:10,200"` |
| `end_time` | TEXT | NO | End time: `"00:00:16,000"` |
| `english_line` | TEXT | NO | English subtitle text |
| `arabic_translation` | TEXT | YES | Arabic translation |
| `grammar_note` | TEXT | YES | Grammar explanation |
| `cultural_note` | TEXT | YES | Cultural context note |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |

**Indexes:**
- `idx_aj_subtitle_entries_section_id` on `section_id`

**Foreign Keys:**
- `section_id` → `aj_sections.id` (CASCADE DELETE)

**Example:**
```json
{
  "id": "uuid-here",
  "section_id": "uuid-here",
  "start_time": "00:00:10,200",
  "end_time": "00:00:16,000",
  "english_line": "Welcome to the introduction episode.",
  "arabic_translation": "مرحباً بك في حلقة المقدمة.",
  "grammar_note": "استخدام زمن المضارع...",
  "cultural_note": "عبارة 'Welcome'...",
  "created_at": "2024-01-01T00:00:00Z"
}
```

---

## Table: `aj_vocabulary_items`

**Purpose:** Interactive vocabulary words within subtitle entries

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `subtitle_id` | UUID | NO | Foreign key → `aj_subtitle_entries.id` |
| `word` | TEXT | NO | English word |
| `arabic` | TEXT | NO | Arabic translation |
| `pronunciation` | TEXT | YES | Pronunciation: `"/ˈpɜːrpəs/"` |
| `examples` | JSONB | YES | Array of example strings |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |

**Indexes:**
- `idx_aj_vocabulary_items_subtitle_id` on `subtitle_id`
- `idx_aj_vocabulary_items_word` on `word`

**Foreign Keys:**
- `subtitle_id` → `aj_subtitle_entries.id` (CASCADE DELETE)

**Example:**
```json
{
  "id": "uuid-here",
  "subtitle_id": "uuid-here",
  "word": "welcome",
  "arabic": "مرحب / أهلاً",
  "pronunciation": "/ˈwelkəm/",
  "examples": [
    "Welcome to our website!",
    "You're always welcome here."
  ],
  "created_at": "2024-01-01T00:00:00Z"
}
```

---

## Table: `aj_vocabulary_words`

**Purpose:** Main vocabulary words list for each episode (quiz/word list)

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `episode_id` | UUID | NO | Foreign key → `aj_episodes.id` |
| `arabic` | TEXT | NO | Arabic word |
| `english` | TEXT | NO | English translation |
| `example` | TEXT | YES | Example usage |
| `order_index` | INTEGER | NO | Order in list (0, 1, 2, ...) |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |

**Indexes:**
- `idx_aj_vocabulary_words_episode_id` on `episode_id`
- `idx_aj_vocabulary_words_order_index` on `(episode_id, order_index)`

**Foreign Keys:**
- `episode_id` → `aj_episodes.id` (CASCADE DELETE)

**Example:**
```json
{
  "id": "uuid-here",
  "episode_id": "uuid-here",
  "arabic": "مرحب",
  "english": "welcome",
  "example": "Welcome to our course!",
  "order_index": 0,
  "created_at": "2024-01-01T00:00:00Z"
}
```

---

## Table: `aj_quiz_items`

**Purpose:** Quiz questions and answers for each episode

**Columns:**
| Column | Type | Nullable | Description |
|--------|------|----------|-------------|
| `id` | UUID | NO | Primary key (auto-generated) |
| `episode_id` | UUID | NO | Foreign key → `aj_episodes.id` |
| `questions` | JSONB | NO | Array of question strings (Arabic) |
| `answers` | JSONB | NO | Array of answer strings (English) |
| `created_at` | TIMESTAMPTZ | NO | Auto-set on insert |

**Indexes:**
- `idx_aj_quiz_items_episode_id` on `episode_id`

**Foreign Keys:**
- `episode_id` → `aj_episodes.id` (CASCADE DELETE)

**Constraints:**
- `aj_quiz_items_length_check`: Ensures `questions` and `answers` arrays have same length
- `UNIQUE(episode_id)`: One quiz per episode

**Example:**
```json
{
  "id": "uuid-here",
  "episode_id": "uuid-here",
  "questions": [
    "مرحب",
    "أهلاً",
    "شكراً"
  ],
  "answers": [
    "welcome",
    "hello",
    "thank you"
  ],
  "created_at": "2024-01-01T00:00:00Z"
}
```

---

## Relationships Diagram

```
┌─────────────────────┐
│   aj_episodes        │
│   (Top-Level Parent)│
└──────────┬──────────┘
           │
           ├─────────────────┬─────────────────┐
           │                 │                 │
           ▼                 ▼                 ▼
┌─────────────────────┐  ┌─────────────────────┐  ┌─────────────────────┐
│   aj_sections       │  │ aj_vocabulary_words  │  │   aj_quiz_items      │
│   (Main, Vocab,     │  │ (Main Vocab List)   │  │   (Questions/Answers)│
│    MS, POV)         │  └─────────────────────┘  └─────────────────────┘
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│ aj_subtitle_entries │
│ (Subtitle Lines)    │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│ aj_vocabulary_items │
│ (Vocab per Subtitle)│
└─────────────────────┘
```

---

## Common Queries

### Get all episodes
```sql
SELECT * FROM aj_episodes;
```

### Get sections for an episode
```sql
SELECT * FROM aj_sections
WHERE episode_id = 'uuid-here'
ORDER BY order_index;
```

### Get subtitle entries for a section
```sql
SELECT * FROM aj_subtitle_entries
WHERE section_id = 'uuid-here';
```

### Get all subtitle entries for an episode (across all sections)
```sql
SELECT ase.*
FROM aj_subtitle_entries ase
JOIN aj_sections asec ON ase.section_id = asec.id
WHERE asec.episode_id = 'uuid-here';
```

### Get vocabulary items for a subtitle
```sql
SELECT * FROM aj_vocabulary_items
WHERE subtitle_id = 'uuid-here';
```

### Get all vocabulary words for an episode
```sql
SELECT * FROM aj_vocabulary_words
WHERE episode_id = 'uuid-here'
ORDER BY order_index;
```

### Get quiz for an episode
```sql
SELECT * FROM aj_quiz_items
WHERE episode_id = 'uuid-here';
```

### Get episode with all related data (sections, subtitles, vocab, quiz)
```sql
SELECT 
    ae.*,
    jsonb_agg(DISTINCT jsonb_build_object(
        'id', asec.id,
        'title', asec.title,
        'audio_url', asec.audio_url,
        'order_index', asec.order_index
    )) as sections,
    jsonb_agg(DISTINCT jsonb_build_object(
        'id', avw.id,
        'arabic', avw.arabic,
        'english', avw.english,
        'example', avw.example
    )) as vocabulary_words
FROM aj_episodes ae
LEFT JOIN aj_sections asec ON asec.episode_id = ae.id
LEFT JOIN aj_vocabulary_words avw ON avw.episode_id = ae.id
WHERE ae.id = 'uuid-here'
GROUP BY ae.id;
```

### Get section with its subtitle entries
```sql
SELECT 
    asec.*,
    jsonb_agg(
        jsonb_build_object(
            'id', ase.id,
            'start_time', ase.start_time,
            'end_time', ase.end_time,
            'english_line', ase.english_line,
            'arabic_translation', ase.arabic_translation
        )
    ) as subtitle_entries
FROM aj_sections asec
LEFT JOIN aj_subtitle_entries ase ON ase.section_id = asec.id
WHERE asec.id = 'uuid-here'
GROUP BY asec.id;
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

1. `idx_aj_episodes_title` - Fast title searches
2. `idx_aj_episodes_level_tag` - Fast level filtering
3. `idx_aj_sections_episode_id` - Fast section lookups
4. `idx_aj_sections_order_index` - Maintain section order
5. `idx_aj_subtitle_entries_section_id` - Fast subtitle lookups
6. `idx_aj_vocabulary_items_subtitle_id` - Fast vocab lookups per subtitle
7. `idx_aj_vocabulary_items_word` - Fast word searches
8. `idx_aj_vocabulary_words_episode_id` - Fast vocab word lookups
9. `idx_aj_vocabulary_words_order_index` - Maintain vocab order
10. `idx_aj_quiz_items_episode_id` - Fast quiz lookups

---

## Row Level Security (RLS)

All tables have RLS enabled with public read access policies:
- `Allow public read access on aj_episodes`
- `Allow public read access on aj_sections`
- `Allow public read access on aj_subtitle_entries`
- `Allow public read access on aj_vocabulary_items`
- `Allow public read access on aj_vocabulary_words`
- `Allow public read access on aj_quiz_items`

**⚠️ For production:** Update policies to require authentication and restrict writes.

---

## Views

### `aj_episodes_with_stats`

View with statistics (section count, vocab count, quiz status):
```sql
SELECT * FROM aj_episodes_with_stats;
```

### `aj_sections_with_stats`

View with subtitle count:
```sql
SELECT * FROM aj_sections_with_stats
WHERE episode_id = 'uuid-here';
```

### `aj_subtitle_entries_with_vocabulary`

View with vocabulary included:
```sql
SELECT * FROM aj_subtitle_entries_with_vocabulary
WHERE section_id = 'uuid-here';
```

---

## Migration Notes

### Key Differences from `education_items` Model

1. **3-Tier Structure**: Episodes → Sections → Subtitle Entries (vs. Items → Subtitle Entries)
2. **Multiple Audio Sources**: Each section has its own `audio_url` (vs. single `song_url` per item)
3. **Section-Level Organization**: Subtitle entries are organized by sections, not directly by episodes
4. **No `updated_at` Column**: AjHog tables use only `created_at` (simpler structure)

### Foreign Key Cascades

All foreign keys use `ON DELETE CASCADE`:
- Deleting an episode deletes all its sections, vocabulary words, and quiz items
- Deleting a section deletes all its subtitle entries
- Deleting a subtitle entry deletes all its vocabulary items

---

**Last Updated:** 2024


