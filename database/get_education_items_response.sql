-- =====================================================
-- QUERY TO GET EDUCATION ITEMS RESPONSE STRUCTURE
-- =====================================================
-- Run this in Supabase SQL Editor to see the exact response
-- that will be returned to the Flutter app
-- =====================================================
-- Copy the JSON output and share it for debugging
-- =====================================================

-- Get all education items with nested data formatted as JSON
SELECT json_agg(
    json_build_object(
        'id', ei.id,
        'title', ei.title,
        'image', ei.image,
        'song_url', ei.song_url,
        'video_id', ei.video_id,
        'level', ei.level,
        'vocabulary_words', COALESCE(
            (
                SELECT json_agg(
                    json_build_object(
                        'id', vw.id,
                        'arabic', vw.arabic,
                        'english', vw.english,
                        'example', vw.example
                    )
                )
                FROM vocabulary_words vw
                WHERE vw.education_item_id = ei.id
            ),
            '[]'::json
        ),
        'quiz_items', COALESCE(
            (
                SELECT json_build_object(
                    'questions', qi.questions,
                    'answers', qi.answers
                )
                FROM quiz_items qi
                WHERE qi.education_item_id = ei.id
                LIMIT 1
            ),
            NULL
        )
    )
    ORDER BY ei.created_at DESC
) as education_items
FROM education_items ei;

-- =====================================================
-- Alternative: Get a single item to see structure
-- =====================================================
-- Uncomment and replace ID to test a specific item
/*
SELECT json_build_object(
    'id', ei.id,
    'title', ei.title,
    'image', ei.image,
    'song_url', ei.song_url,
    'video_id', ei.video_id,
    'level', ei.level,
    'vocabulary_words', COALESCE(
        (
            SELECT json_agg(
                json_build_object(
                    'id', vw.id,
                    'arabic', vw.arabic,
                    'english', vw.english,
                    'example', vw.example
                )
            )
            FROM vocabulary_words vw
            WHERE vw.education_item_id = ei.id
        ),
        '[]'::json
    ),
    'quiz_items', COALESCE(
        (
            SELECT json_build_object(
                'questions', qi.questions,
                'answers', qi.answers
            )
            FROM quiz_items qi
            WHERE qi.education_item_id = ei.id
            LIMIT 1
        ),
        NULL
    )
) as education_item
FROM education_items ei
WHERE ei.id = 'YOUR_EDUCATION_ITEM_ID_HERE'
LIMIT 1;
*/

