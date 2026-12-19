CREATE TABLE IF NOT EXISTS community_activity (
    activity_id INT PRIMARY KEY,
    activity_name TEXT NOT NULL,
    activity_type TEXT NOT NULL,
    day TEXT NOT NULL,
    participants INT NOT NULL,
    duration INT NOT NULL
);

INSERT INTO community_activity VALUES
    (1, 'Tree Plantation', 'Environmental', 'Monday', 25, 120),
    (2, 'Clean-Up Drive', 'Environmental', 'Tuesday', 40, 90),
    (3, 'Food Donation', 'Social', 'Wednesday', 30, 60),
    (4, 'Blood Donation Camp', 'Health', 'Thursday', 50, 180),
    (5, 'Yoga Session', 'Health', 'Friday', 20, 60),
    (6, 'Community Teaching', 'Social', 'Saturday', 35, 120);

-- Display all activities
SELECT * FROM community_activity;

-- Sort activities by participants in ascending order
SELECT activity_name, participants
FROM community_activity
ORDER BY participants ASC;

-- Sort activities by participants in descending order
SELECT activity_name, participants
FROM community_activity
ORDER BY participants DESC;

-- Sort by activity type and participants
SELECT activity_name, activity_type, participants
FROM community_activity
ORDER BY activity_type ASC, participants DESC;

-- Show top 3 activities with the highest participants
SELECT activity_name, participants
FROM community_activity
ORDER BY participants DESC
LIMIT 3;

-- Show first 5 activities sorted by duration
SELECT activity_name, duration
FROM community_activity
ORDER BY duration ASC
LIMIT 5;

-- Count activities by type
SELECT activity_type, COUNT(*) AS activity_count
FROM community_activity
GROUP BY activity_type;

-- Calculate total duration and average participants by type
SELECT activity_type,
       SUM(duration) AS total_duration,
       AVG(participants) AS average_participants
FROM community_activity
GROUP BY activity_type;

-- Show activity types having more than 2 activities
SELECT activity_type, COUNT(*) AS activity_count
FROM community_activity
GROUP BY activity_type
HAVING COUNT(*) > 2;

-- Show activity types with average participants greater than 25
SELECT activity_type, AVG(participants) AS average_participants
FROM community_activity
GROUP BY activity_type
HAVING AVG(participants) > 25;