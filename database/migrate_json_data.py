#!/usr/bin/env python3
"""
Migration Script: JSON to Supabase
=====================================
This script migrates data from "Heartstrings and Goodbyes.json" to Supabase tables.

Prerequisites:
1. Install required packages:
   pip install supabase python-dotenv

2. Create a .env file with:
   SUPABASE_URL=your_supabase_url
   SUPABASE_KEY=your_supabase_anon_key

3. Run the script:
   python migrate_json_data.py
"""

import json
import os
from typing import List, Dict, Any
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

# Path to JSON file
JSON_FILE_PATH = "assets/srts/Heartstrings and Goodbyes.json"


def load_json_file(file_path: str) -> List[Dict[str, Any]]:
    """Load and parse JSON file."""
    with open(file_path, 'r', encoding='utf-8') as f:
        return json.load(f)


def insert_education_item() -> str:
    """Insert the education item and return its ID."""
    education_item_data = {
        "title": "Heartstrings and Goodbyes",
        "image": "assets/images/Heartstrings and Goodbyes.jpg",
        "song_url": "https://drive.google.com/uc?export=download&id=1j0lQ6uNZU_8OCBNly7dAccoanuXf-AQ4",
        "video_id": None,
        "level": {
            "A1": "5%",
            "A2": "10%",
            "B1": "20%",
            "B2": "30%",
            "C1": "25%",
            "C2": "10%"
        }
    }
    
    result = supabase.table("education_items").insert(education_item_data).execute()
    education_item_id = result.data[0]["id"]
    print(f"✅ Inserted education item: {education_item_id}")
    return education_item_id


def insert_subtitle_entries(education_item_id: str, subtitle_data: List[Dict[str, Any]]):
    """Insert subtitle entries with their vocabulary."""
    for index, subtitle in enumerate(subtitle_data):
        # Prepare subtitle entry data
        subtitle_entry_data = {
            "education_item_id": education_item_id,
            "start_time": subtitle["startTime"],
            "end_time": subtitle["endTime"],
            "english_line": subtitle["englishLine"],
            "arabic_translation": subtitle.get("arabicTranslation"),
            "grammar_note": subtitle.get("grammarNote"),
            "cultural_note": subtitle.get("culturalNote"),
            "order_index": index
        }
        
        # Insert subtitle entry
        result = supabase.table("subtitle_entries").insert(subtitle_entry_data).execute()
        subtitle_id = result.data[0]["id"]
        
        # Insert vocabulary items for this subtitle
        if "vocabulary" in subtitle and subtitle["vocabulary"]:
            insert_vocabulary_items(subtitle_id, subtitle["vocabulary"])
        
        print(f"✅ Inserted subtitle {index + 1}/{len(subtitle_data)}: {subtitle_id}")
    
    print(f"✅ Inserted {len(subtitle_data)} subtitle entries")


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
        
        supabase.table("vocabulary_items").insert(vocab_data).execute()


def insert_vocabulary_words(education_item_id: str):
    """Insert main vocabulary words list."""
    vocabulary_words = [
        {"arabic": "لقد فعلت ذلك عمدا", "english": "You did it on purpose", 
         "example": "If I didn't know better, I would say you did it on purpose.\n \nإذا لم أكن علي دراية، فسأقول إنك فعلت ذلك عن قصد", "order": 0},
        {"arabic": "عواقب", "english": "consequences", "example": None, "order": 1},
        {"arabic": "حقيقية", "english": "Bona fide", "example": None, "order": 2},
        {"arabic": "تلعثم", "english": "Slurring", "example": None, "order": 3},
        {"arabic": "مشهور بسوء السمعة", "english": "notorious", "example": None, "order": 4},
        {"arabic": "اصبع السبابة", "english": "index finger", "example": None, "order": 5},
        {"arabic": "يهدئ", "english": "pacifies", "example": None, "order": 6},
        {"arabic": "امعاء", "english": "intestine", "example": None, "order": 7},
        {"arabic": "بكل صراحه", "english": "In all fairness", "example": None, "order": 8},
        {"arabic": "خوض و تعمق", "english": "Delving", "example": None, "order": 9},
        {"arabic": "مجنون", "english": "lunatic", "example": None, "order": 10},
        {"arabic": "بسخرية - باستهزاء", "english": "sarcastically", "example": None, "order": 11},
        {"arabic": "عدواني - محارب", "english": "Belligerent", "example": None, "order": 12},
        {"arabic": "قبيحة", "english": "unsightly", "example": None, "order": 13},
        {"arabic": "خشنة - علقة", "english": "snagged", "example": None, "order": 14},
        {"arabic": "خطر تهديد", "english": "Threat", "example": None, "order": 15},
        {"arabic": "بشدة - بقوة", "english": "Fiercely", "example": None, "order": 16},
        {"arabic": "فائض", "english": "Surplus", "example": None, "order": 17},
        {"arabic": "تراكم - تجمع", "english": "Accumulated", "example": None, "order": 18},
    ]
    
    for vocab in vocabulary_words:
        vocab_data = {
            "education_item_id": education_item_id,
            "arabic": vocab["arabic"],
            "english": vocab["english"],
            "example": vocab["example"],
            "order_index": vocab["order"]
        }
        
        supabase.table("vocabulary_words").insert(vocab_data).execute()
    
    print(f"✅ Inserted {len(vocabulary_words)} vocabulary words")


def insert_quiz_items(education_item_id: str):
    """Insert quiz questions and answers."""
    questions = [
        "لقد فعلت ذلك عمدا",
        "عواقب",
        "حقيقية",
        "تلعثم",
        "مشهور بسوء السمعة",
        "اصبع السبابة",
        "يهدئ",
        "امعاء",
        "بكل صراحه",
        "خوض و تعمق",
        "مجنون",
        "بسخرية - باستهزاء",
        "عدواني - محارب",
        "قبيحة",
        "خشنة - علقة",
        "خطر تهديد",
        "بشدة - بقوة",
        "فائض",
        "تراكم - تجمع"
    ]
    
    answers = [
        "You did it on purpose",
        "consequences",
        "Bona fide",
        "Slurring",
        "notorious",
        "index finger",
        "pacifies",
        "intestine",
        "In all fairness",
        "Delving",
        "lunatic",
        "sarcastically",
        "Belligerent",
        "unsightly",
        "snagged",
        "Threat",
        "Fiercely",
        "Surplus",
        "Accumulated"
    ]
    
    quiz_data = {
        "education_item_id": education_item_id,
        "questions": questions,
        "answers": answers
    }
    
    supabase.table("quiz_items").insert(quiz_data).execute()
    print(f"✅ Inserted quiz with {len(questions)} questions")


def main():
    """Main migration function."""
    print("🚀 Starting migration from JSON to Supabase...")
    print("=" * 60)
    
    try:
        # Step 1: Load JSON file
        print("\n📂 Step 1: Loading JSON file...")
        subtitle_data = load_json_file(JSON_FILE_PATH)
        print(f"✅ Loaded {len(subtitle_data)} subtitle entries from JSON")
        
        # Step 2: Insert education item
        print("\n📝 Step 2: Inserting education item...")
        education_item_id = insert_education_item()
        
        # Step 3: Insert subtitle entries
        print("\n📝 Step 3: Inserting subtitle entries...")
        insert_subtitle_entries(education_item_id, subtitle_data)
        
        # Step 4: Insert vocabulary words
        print("\n📝 Step 4: Inserting vocabulary words...")
        insert_vocabulary_words(education_item_id)
        
        # Step 5: Insert quiz items
        print("\n📝 Step 5: Inserting quiz items...")
        insert_quiz_items(education_item_id)
        
        print("\n" + "=" * 60)
        print("✅ Migration completed successfully!")
        print("=" * 60)
        
    except Exception as e:
        print(f"\n❌ Error during migration: {str(e)}")
        import traceback
        traceback.print_exc()
        raise


if __name__ == "__main__":
    main()

