#!/usr/bin/env python3
"""
Migration Script: AjHog JSON to Supabase
=========================================
This script migrates data from AjHog JSON files to Supabase tables.
Follows the 3-tier structure: Episodes -> Sections -> Subtitle Entries

Prerequisites:
1. Install required packages:
   pip install supabase python-dotenv

2. Create a .env file with:
   SUPABASE_URL=your_supabase_url
   SUPABASE_KEY=your_supabase_anon_key

3. Prepare your JSON files in the expected structure:
   {
     "title": "Intro",
     "image": "assets/images/intro.jpg",
     "level_tag": "A1",
     "sections": [
       {
         "title": "Main Story",
         "audio_url": "https://...",
         "order_index": 0,
         "subtitle_entries": [
           {
             "startTime": "00:00:10,200",
             "endTime": "00:00:16,000",
             "englishLine": "...",
             "arabicTranslation": "...",
             "grammarNote": "...",
             "culturalNote": "...",
             "vocabulary": [...]
           }
         ]
       }
     ],
     "vocabulary_words": [...],
     "quiz": {
       "questions": [...],
       "answers": [...]
     }
   }

4. Run the script:
   python migrate_aj_hog.py
"""

import json
import os
from typing import List, Dict, Any, Optional
from dotenv import load_dotenv
from supabase import create_client, Client

# Load environment variables
load_dotenv()

# Supabase configuration
SUPABASE_URL = os.getenv("SUPABASE_URL")
SUPABASE_KEY = os.getenv("SUPABASE_KEY")

if not SUPABASE_URL or not SUPABASE_KEY:
    raise ValueError("Please set SUPABASE_URL and SUPABASE_KEY in .env file")

# Initialize Supabase client
supabase: Client = create_client(SUPABASE_URL, SUPABASE_KEY)

# Path to JSON file (update this to your actual JSON file path)
JSON_FILE_PATH = "assets/srts/Aj Hog/Intro.json"  # Update this path as needed


def load_json_file(file_path: str) -> Dict[str, Any]:
    """Load and parse JSON file."""
    with open(file_path, 'r', encoding='utf-8') as f:
        return json.load(f)


def insert_episode(episode_data: Dict[str, Any]) -> str:
    """Insert the episode and return its ID."""
    episode_insert = {
        "title": episode_data["title"],
        "image": episode_data.get("image"),
        "level_tag": episode_data.get("level_tag")
    }
    
    result = supabase.table("aj_episodes").insert(episode_insert).execute()
    episode_id = result.data[0]["id"]
    print(f"✅ Inserted episode: {episode_id} - {episode_data['title']}")
    return episode_id


def insert_section(episode_id: str, section_data: Dict[str, Any], order_index: int) -> str:
    """Insert a section and return its ID."""
    section_insert = {
        "episode_id": episode_id,
        "title": section_data["title"],
        "audio_url": section_data.get("audio_url"),
        "order_index": order_index
    }
    
    result = supabase.table("aj_sections").insert(section_insert).execute()
    section_id = result.data[0]["id"]
    print(f"  ✅ Inserted section: {section_id} - {section_data['title']}")
    return section_id


def insert_subtitle_entries(section_id: str, subtitle_data: List[Dict[str, Any]]):
    """Insert subtitle entries with their vocabulary."""
    for index, subtitle in enumerate(subtitle_data):
        # Prepare subtitle entry data
        subtitle_entry_data = {
            "section_id": section_id,
            "start_time": subtitle["startTime"],
            "end_time": subtitle["endTime"],
            "english_line": subtitle["englishLine"],
            "arabic_translation": subtitle.get("arabicTranslation"),
            "grammar_note": subtitle.get("grammarNote"),
            "cultural_note": subtitle.get("culturalNote")
        }
        
        # Insert subtitle entry
        result = supabase.table("aj_subtitle_entries").insert(subtitle_entry_data).execute()
        subtitle_id = result.data[0]["id"]
        
        # Insert vocabulary items for this subtitle
        if "vocabulary" in subtitle and subtitle["vocabulary"]:
            insert_vocabulary_items(subtitle_id, subtitle["vocabulary"])
        
        if (index + 1) % 10 == 0:
            print(f"    ✅ Inserted {index + 1}/{len(subtitle_data)} subtitle entries")
    
    print(f"    ✅ Inserted {len(subtitle_data)} subtitle entries for section")


def insert_vocabulary_items(subtitle_id: str, vocabulary_list: List[Dict[str, Any]]):
    """Insert vocabulary items for a subtitle entry."""
    for vocab in vocabulary_list:
        vocab_data = {
            "subtitle_id": subtitle_id,
            "word": vocab["word"],
            "arabic": vocab["arabic"],
            "pronunciation": vocab.get("pronunciation"),
            "examples": vocab.get("examples", [])
        }
        
        supabase.table("aj_vocabulary_items").insert(vocab_data).execute()


def insert_vocabulary_words(episode_id: str, vocabulary_words: List[Dict[str, Any]]):
    """Insert main vocabulary words list for the episode."""
    for index, vocab in enumerate(vocabulary_words):
        vocab_data = {
            "episode_id": episode_id,
            "arabic": vocab["arabic"],
            "english": vocab["english"],
            "example": vocab.get("example"),
            "order_index": vocab.get("order_index", index)
        }
        
        supabase.table("aj_vocabulary_words").insert(vocab_data).execute()
    
    print(f"✅ Inserted {len(vocabulary_words)} vocabulary words")


def insert_quiz_items(episode_id: str, quiz_data: Dict[str, Any]):
    """Insert quiz questions and answers for the episode."""
    questions = quiz_data.get("questions", [])
    answers = quiz_data.get("answers", [])
    
    if not questions or not answers:
        print("⚠️  No quiz data found, skipping quiz insertion")
        return
    
    if len(questions) != len(answers):
        raise ValueError(f"Questions and answers arrays must have the same length. "
                        f"Found {len(questions)} questions and {len(answers)} answers")
    
    quiz_insert = {
        "episode_id": episode_id,
        "questions": questions,
        "answers": answers
    }
    
    supabase.table("aj_quiz_items").insert(quiz_insert).execute()
    print(f"✅ Inserted quiz with {len(questions)} questions")


def migrate_episode(episode_data: Dict[str, Any]):
    """Migrate a single episode with all its sections and data."""
    print(f"\n📝 Migrating episode: {episode_data['title']}")
    print("=" * 60)
    
    # Step 1: Insert episode
    episode_id = insert_episode(episode_data)
    
    # Step 2: Insert sections and their subtitle entries
    sections = episode_data.get("sections", [])
    print(f"\n📝 Inserting {len(sections)} sections...")
    
    for section_index, section in enumerate(sections):
        section_id = insert_section(episode_id, section, section_index)
        
        # Insert subtitle entries for this section
        subtitle_entries = section.get("subtitle_entries", [])
        if subtitle_entries:
            print(f"  📝 Inserting {len(subtitle_entries)} subtitle entries...")
            insert_subtitle_entries(section_id, subtitle_entries)
        else:
            print(f"  ⚠️  No subtitle entries found for section: {section['title']}")
    
    # Step 3: Insert vocabulary words (episode level)
    vocabulary_words = episode_data.get("vocabulary_words", [])
    if vocabulary_words:
        print(f"\n📝 Inserting vocabulary words...")
        insert_vocabulary_words(episode_id, vocabulary_words)
    else:
        print(f"\n⚠️  No vocabulary words found")
    
    # Step 4: Insert quiz items (episode level)
    quiz_data = episode_data.get("quiz")
    if quiz_data:
        print(f"\n📝 Inserting quiz items...")
        insert_quiz_items(episode_id, quiz_data)
    else:
        print(f"\n⚠️  No quiz data found")
    
    print(f"\n✅ Completed migration for episode: {episode_data['title']}")
    return episode_id


def main():
    """Main migration function."""
    print("🚀 Starting AjHog migration from JSON to Supabase...")
    print("=" * 60)
    
    try:
        # Step 1: Load JSON file
        print(f"\n📂 Step 1: Loading JSON file from {JSON_FILE_PATH}...")
        if not os.path.exists(JSON_FILE_PATH):
            raise FileNotFoundError(f"JSON file not found: {JSON_FILE_PATH}")
        
        episode_data = load_json_file(JSON_FILE_PATH)
        print(f"✅ Loaded episode data: {episode_data.get('title', 'Unknown')}")
        
        # Step 2: Migrate episode
        print(f"\n📝 Step 2: Migrating episode...")
        episode_id = migrate_episode(episode_data)
        
        print("\n" + "=" * 60)
        print("✅ Migration completed successfully!")
        print(f"Episode ID: {episode_id}")
        print("=" * 60)
        
    except Exception as e:
        print(f"\n❌ Error during migration: {str(e)}")
        import traceback
        traceback.print_exc()
        raise


if __name__ == "__main__":
    main()


