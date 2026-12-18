-- CS50 SQL
-- Lecture 1: Relating
-- Topic: Subqueries

-- Example 1: Find the ID of a publisher
SELECT "id"
FROM "publishers"
WHERE "publisher" = 'Fitzcarraldo Editions';


-- Example 2: Find books published by a specific publisher
SELECT "title"
FROM "books"
WHERE "publisher_id" = 5;


-- Example 3: Use a subquery to find books by publisher
SELECT "title"
FROM "books"
WHERE "publisher_id" = (
    SELECT "id"
    FROM "publishers"
    WHERE "publisher" = 'Fitzcarraldo Editions'
);
