-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH ranked_scores AS (
    SELECT
        subject,
        quiz_date,
        score,
        FIRST_VALUE(score) OVER (
            PARTITION BY subject
            ORDER BY quiz_date
        ) AS first_score,
        FIRST_VALUE(score) OVER (
            PARTITION BY subject
            ORDER BY quiz_date DESC
        ) AS last_score
    FROM daily_quiz_scores
)
SELECT DISTINCT
    subject,
    first_score,
    last_score,
    last_score - first_score AS score_improvement
FROM ranked_scores
ORDER BY subject;
