-- =====================================================
-- MIGRATION SCRIPT: JSON to Supabase
-- =====================================================
-- This script migrates data from "Heartstrings and Goodbyes.json"
-- and education_item_model.dart to Supabase tables
-- =====================================================
-- IMPORTANT: Run this AFTER creating the schema tables
-- =====================================================

-- =====================================================
-- STEP 1: Insert Education Item
-- =====================================================
-- Insert the main education item for "Heartstrings and Goodbyes"
INSERT INTO education_items (
    title,
    image,
    song_url,
    video_id,
    level
) VALUES (
    'Heartstrings and Goodbyes',
    'assets/images/Heartstrings and Goodbyes.jpg',
    'https://drive.google.com/uc?export=download&id=1j0lQ6uNZU_8OCBNly7dAccoanuXf-AQ4',
    NULL,
    '{"A1": "5%", "A2": "10%", "B1": "20%", "B2": "30%", "C1": "25%", "C2": "10%"}'::jsonb
) RETURNING id;

-- Save the returned UUID as a variable (you'll need to replace this with actual UUID)
-- For now, we'll use a CTE to get the ID

WITH education_item AS (
    INSERT INTO education_items (
        title,
        image,
        song_url,
        video_id,
        level
    ) VALUES (
        'Heartstrings and Goodbyes',
        'assets/images/Heartstrings and Goodbyes.jpg',
        'https://drive.google.com/uc?export=download&id=1j0lQ6uNZU_8OCBNly7dAccoanuXf-AQ4',
        NULL,
        '{"A1": "5%", "A2": "10%", "B1": "20%", "B2": "30%", "C1": "25%", "C2": "10%"}'::jsonb
    ) RETURNING id
),

-- =====================================================
-- STEP 2: Insert Subtitle Entries
-- =====================================================
-- Insert all subtitle entries from the JSON file
subtitle_1 AS (
    INSERT INTO subtitle_entries (
        education_item_id,
        start_time,
        end_time,
        english_line,
        arabic_translation,
        grammar_note,
        cultural_note,
        order_index
    )
    SELECT 
        ei.id,
        '00:00:10,200',
        '00:00:16,000',
        'you did it on purpose I can see it in your eye.',
        'لقد فعلت ذلك عن قصد، أستطيع أن أرى ذلك في عينيك.',
        'استخدام زمن الماضي البسيط (Past Simple) ''did'' لحدث اكتمل. ''on purpose'' هو مصطلح (idiom) يعني ''عمدًا''. ''can see'' (Modal + verb) للتعبير عن القدرة الحالية.',
        'عبارة ''on purpose'' (عن قصد) لها ثقل عاطفي كبير، وغالبًا ما تحمل نبرة اتهام بأن الفعل لم يكن خطأ بل كان نية مبيتة للإيذاء.',
        0
    FROM education_item ei
    RETURNING id
),

-- Continue with more subtitle entries...
-- Note: In a real migration, you would insert all subtitle entries
-- This is a template showing the pattern

-- =====================================================
-- STEP 3: Insert Vocabulary Items for Each Subtitle
-- =====================================================
-- Insert vocabulary items associated with subtitle entries
vocab_1 AS (
    INSERT INTO vocabulary_items (
        subtitle_id,
        word,
        arabic,
        pronunciation,
        examples
    )
    SELECT 
        s1.id,
        'purpose',
        'قصد / غرض',
        '/ˈpɜːrpəs/',
        '["What is the purpose of your visit?", "He claims he broke it by accident, but I know he did it on purpose."]'::jsonb
    FROM subtitle_1 s1
    RETURNING id
)

-- Continue with more vocabulary items...

-- =====================================================
-- STEP 4: Insert Vocabulary Words (Main List)
-- =====================================================
-- Insert vocabulary words from the words array in EducationItemModel
INSERT INTO vocabulary_words (
    education_item_id,
    arabic,
    english,
    example,
    order_index
)
SELECT 
    ei.id,
    vocab_data.arabic,
    vocab_data.english,
    vocab_data.example,
    vocab_data.order_index
FROM education_items ei
CROSS JOIN LATERAL (
    VALUES
        ('لقد فعلت ذلك عمدا', 'You did it on purpose', 'If I didn''t know better, I would say you did it on purpose.\n \nإذا لم أكن علي دراية، فسأقول إنك فعلت ذلك عن قصد', 0),
        ('عواقب', 'consequences', NULL, 1),
        ('حقيقية', 'Bona fide', NULL, 2),
        ('تلعثم', 'Slurring', NULL, 3),
        ('مشهور بسوء السمعة', 'notorious', NULL, 4),
        ('اصبع السبابة', 'index finger', NULL, 5),
        ('يهدئ', 'pacifies', NULL, 6),
        ('امعاء', 'intestine', NULL, 7),
        ('بكل صراحه', 'In all fairness', NULL, 8),
        ('خوض و تعمق', 'Delving', NULL, 9),
        ('مجنون', 'lunatic', NULL, 10),
        ('بسخرية - باستهزاء', 'sarcastically', NULL, 11),
        ('عدواني - محارب', 'Belligerent', NULL, 12),
        ('قبيحة', 'unsightly', NULL, 13),
        ('خشنة - علقة', 'snagged', NULL, 14),
        ('خطر تهديد', 'Threat', NULL, 15),
        ('بشدة - بقوة', 'Fiercely', NULL, 16),
        ('فائض', 'Surplus', NULL, 17),
        ('تراكم - تجمع', 'Accumulated', NULL, 18)
) AS vocab_data(arabic, english, example, order_index)
WHERE ei.title = 'Heartstrings and Goodbyes';

-- =====================================================
-- STEP 5: Insert Quiz Items
-- =====================================================
-- Insert questions and answers from EducationItemModel
INSERT INTO quiz_items (
    education_item_id,
    questions,
    answers
)
SELECT 
    ei.id,
    '["لقد فعلت ذلك عمدا", "عواقب", "حقيقية", "تلعثم", "مشهور بسوء السمعة", "اصبع السبابة", "يهدئ", "امعاء", "بكل صراحه", "خوض و تعمق", "مجنون", "بسخرية - باستهزاء", "عدواني - محارب", "قبيحة", "خشنة - علقة", "خطر تهديد", "بشدة - بقوة", "فائض", "تراكم - تجمع"]'::jsonb,
    '["You did it on purpose", "consequences", "Bona fide", "Slurring", "notorious", "index finger", "pacifies", "intestine", "In all fairness", "Delving", "lunatic", "sarcastically", "Belligerent", "unsightly", "snagged", "Threat", "Fiercely", "Surplus", "Accumulated"]'::jsonb
FROM education_items ei
WHERE ei.title = 'Heartstrings and Goodbyes';

-- =====================================================
-- IMPORTANT NOTE FOR SUBTITLE ENTRIES
-- =====================================================
-- The subtitle entries insertion is complex due to the vocabulary relationships
-- You have two options:

-- OPTION 1: Use a script (Python/Node.js) to parse the JSON and insert
-- OPTION 2: Manually insert each subtitle entry with its vocabulary

-- For a complete migration, you would need to:
-- 1. Parse the JSON file
-- 2. Insert each subtitle entry
-- 3. Insert vocabulary items for each subtitle
-- 4. Maintain the order_index

-- This template shows the pattern for one entry.
-- In production, use a proper migration script or tool.

-- =====================================================
-- VERIFICATION QUERIES
-- =====================================================

-- Check if education item was created
SELECT * FROM education_items WHERE title = 'Heartstrings and Goodbyes';

-- Check subtitle count
SELECT COUNT(*) as subtitle_count 
FROM subtitle_entries se
JOIN education_items ei ON se.education_item_id = ei.id
WHERE ei.title = 'Heartstrings and Goodbyes';

-- Check vocabulary words count
SELECT COUNT(*) as vocab_words_count
FROM vocabulary_words vw
JOIN education_items ei ON vw.education_item_id = ei.id
WHERE ei.title = 'Heartstrings and Goodbyes';

-- Check if quiz was created
SELECT * FROM quiz_items qi
JOIN education_items ei ON qi.education_item_id = ei.id
WHERE ei.title = 'Heartstrings and Goodbyes';

-- =====================================================
-- END OF MIGRATION SCRIPT
-- =====================================================

