-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH daily_message_counts AS (
  -- Count messages per user per day
  SELECT 
    DATE(sent_at) AS message_date,
    sender_id,
    COUNT(*) AS message_count
  FROM npn_messages
  GROUP BY DATE(sent_at), sender_id
),
daily_max_counts AS (
  -- Find the maximum message count for each day
  SELECT 
    message_date,
    MAX(message_count) AS max_count
  FROM daily_message_counts
  GROUP BY message_date
)
-- Get all users who sent the maximum number of messages each day
SELECT 
  dmc.message_date,
  u.user_name,
  dmc.message_count
FROM daily_message_counts dmc
JOIN daily_max_counts dmx 
  ON dmc.message_date = dmx.message_date 
  AND dmc.message_count = dmx.max_count
JOIN npn_users u 
  ON dmc.sender_id = u.user_id
ORDER BY dmc.message_date, u.user_name;
