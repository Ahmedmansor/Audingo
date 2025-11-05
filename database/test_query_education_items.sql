-- =====================================================
-- TEST QUERY: Get Education Items with Nested Data
-- =====================================================
-- Run this query in Supabase SQL Editor to see the exact
-- structure of the response that Supabase returns
-- =====================================================

-- Query 1: Get all education items with nested data
-- This matches what the Flutter app is requesting
SELECT 
    ei.*,
    json_agg(
        json_build_object(
            'id', vw.id,
            'arabic', vw.arabic,
            'english', vw.english,
            'example', vw.example
        )
    ) FILTER (WHERE vw.id IS NOT NULL) as vocabulary_words,
    json_build_object(
        'questions', qi.questions,
        'answers', qi.answers
    ) as quiz_items
FROM education_items ei
LEFT JOIN vocabulary_words vw ON vw.education_item_id = ei.id
LEFT JOIN quiz_items qi ON qi.education_item_id = ei.id
GROUP BY ei.id, qi.questions, qi.answers
ORDER BY ei.created_at DESC;

-- =====================================================
-- Query 2: Get a single education item by ID
-- =====================================================
-- Replace 'YOUR_EDUCATION_ITEM_ID' with an actual UUID
/*
SELECT 
    ei.*,
    json_agg(
        json_build_object(
            'id', vw.id,
            'arabic', vw.arabic,
            'english', vw.english,
            'example', vw.example
        )
    ) FILTER (WHERE vw.id IS NOT NULL) as vocabulary_words,
    json_build_object(
        'questions', qi.questions,
        'answers', qi.answers
    ) as quiz_items
FROM education_items ei
LEFT JOIN vocabulary_words vw ON vw.education_item_id = ei.id
LEFT JOIN quiz_items qi ON qi.education_item_id = ei.id
WHERE ei.id = 'YOUR_EDUCATION_ITEM_ID'
GROUP BY ei.id, qi.questions, qi.answers;
*/

-- =====================================================
-- Query 3: Test what Supabase PostgREST returns
-- =====================================================
-- This is what the Flutter app actually uses via Supabase client
-- The response structure might be different from the SQL query above
-- because PostgREST formats nested data differently

-- In Supabase client, this query:
-- .from('education_items').select('*, vocabulary_words(*), quiz_items(questions, answers)')
-- 
-- Returns a structure that might look like:
-- [
--   {
--     "id": "...",
--     "title": "...",
--     "image": "...",
--     "vocabulary_words": [...] or {...},  <- Can be List or Map
--     "quiz_items": [...] or {...}        <- Can be List or Map
--   }
-- ]

-- =====================================================
-- Query 4: Check data types and structure
-- =====================================================
-- Run this to see the actual data and check if quiz_items
-- is returned as an array or object
SELECT 
    ei.id,
    ei.title,
    ei.image,
    ei.song_url,
    ei.video_id,
    ei.level,
    -- Check vocabulary_words structure
    (
        SELECT json_agg(vw.*)
        FROM vocabulary_words vw
        WHERE vw.education_item_id = ei.id
    ) as vocabulary_words,
    -- Check quiz_items structure (should be single object due to UNIQUE constraint)
    (
        SELECT json_build_object(
            'questions', qi.questions,
            'answers', qi.answers
        )
        FROM quiz_items qi
        WHERE qi.education_item_id = ei.id
        LIMIT 1
    ) as quiz_items
FROM education_items ei
ORDER BY ei.created_at DESC
LIMIT 1;

-- =====================================================
-- Query 5: Debug - Check if quiz_items exists
-- =====================================================
SELECT 
    ei.id,
    ei.title,
    COUNT(DISTINCT vw.id) as vocab_count,
    COUNT(DISTINCT qi.id) as quiz_count,
    CASE 
        WHEN qi.id IS NOT NULL THEN 'Has Quiz'
        ELSE 'No Quiz'
    END as quiz_status
FROM education_items ei
LEFT JOIN vocabulary_words vw ON vw.education_item_id = ei.id
LEFT JOIN quiz_items qi ON qi.education_item_id = ei.id
GROUP BY ei.id, ei.title, qi.id
ORDER BY ei.created_at DESC;

-- =====================================================
-- NOTES:
-- =====================================================
-- 1. Supabase PostgREST returns nested data in a specific format:
--    - One-to-many relationships: Array of objects
--    - One-to-one relationships: Can be a single object or array with one item
--
-- 2. Since quiz_items has UNIQUE(education_item_id), it's a one-to-one
--    relationship, so it might return as a Map instead of List
--
-- 3. vocabulary_words is one-to-many, so it should return as a List
--
-- 4. Run Query 4 and share the JSON output to see the exact structure
-- =====================================================

