-- DROP TABLE IF EXISTS Person_Interest CASCADE;
-- DROP TABLE IF EXISTS Person CASCADE;
-- DROP TABLE IF EXISTS Interest CASCADE;
-- DROP TABLE IF EXISTS Location CASCADE;

-- Step 1: Create tables
CREATE TABLE Location (
    id SERIAL PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL
);

CREATE TABLE Person (
    id SERIAL PRIMARY KEY,
    firstName VARCHAR(100) NOT NULL,
    lastName VARCHAR(100) NOT NULL,
    age INTEGER NOT NULL,
    location_id INTEGER NOT NULL,
    FOREIGN KEY (location_id) REFERENCES Location(id)
);

CREATE TABLE Interest (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL
);

CREATE TABLE Person_Interest (
    person_id INTEGER NOT NULL,
    interest_id INTEGER NOT NULL,
    PRIMARY KEY (person_id, interest_id),
    FOREIGN KEY (person_id) REFERENCES Person(id),
    FOREIGN KEY (interest_id) REFERENCES Interest(id)
);




-- Step 2: Populate Location table
INSERT INTO Location (city, state, country) VALUES
('Nashville', 'Tennessee', 'United States'),
('Memphis', 'Tennessee', 'United States'),
('Phoenix', 'Arizona', 'United States'),
('Denver', 'Colorado', 'United States');

-- -- Debugging: View inserted Location data
-- SELECT * FROM Location;





-- Step 3: Populate Person table
INSERT INTO Person (firstName, lastName, age, location_id) VALUES
('Chickie', 'Ourtic', 21, 1),
('Hilton', 'O''Hanley', 37, 1),
('Barbe', 'Purver', 50, 3),
('Reeta', 'Sammons', 34, 2),
('Abbott', 'Fisbburne', 49, 1),
('Winnie', 'Whines', 19, 4),
('Samantha', 'Leese', 35, 2),
('Edouard', 'Lorimer', 29, 1),
('Mattheus', 'Shaplin', 27, 3),
('Donnell', 'Corney', 25, 3),
('Wallis', 'Kauschke', 28, 3),
('Melva', 'Lanham', 20, 2),
('Amelina', 'McNirlan', 22, 4),
('Courtney', 'Holley', 22, 1),
('Sigismond', 'Vala', 21, 4),
('Jacquelynn', 'Halfacre', 24, 2),
('Alanna', 'Spino', 25, 3),
('Isa', 'Slight', 32, 1),
('Kakalina', 'Renne', 26, 3);

-- --Debugging: View inserted Person data
-- SELECT * FROM Person;





-- Step 4: Populate Interest table
INSERT INTO Interest (title) VALUES
('Programming'),
('Gaming'),
('Computers'),
('Music'),
('Movies'),
('Cooking'),
('Sports');

-- -- -- Debugging: View inserted Interest data
-- SELECT * FROM Interest;





-- Step 5: Populate Person_Interest table
INSERT INTO Person_Interest (person_id, interest_id) VALUES
(1, 1), (1, 2), (1, 6), (2, 1), (2, 7), (2, 4), (3, 1), (3, 3), (3, 4),
(4, 1), (4, 2), (4, 7), (5, 6), (5, 3), (5, 4), (6, 2), (6, 7), (7, 1),
(7, 3), (8, 2), (8, 4), (9, 5), (9, 6), (10, 7), (10, 5), (11, 1), (11, 2),
(11, 5), (12, 1), (12, 4), (12, 5), (13, 2), (13, 3), (13, 7), (14, 2),
(14, 4), (14, 6), (15, 1), (15, 5), (15, 7), (16, 2), (16, 3), (16, 4),
(17, 1), (17, 3), (17, 5), (17, 7), (18, 2), (18, 4), (18, 6), (19, 1),
(19, 2), (19, 3), (19, 4), (19, 5), (19, 6), (19, 7);

-- Debugging: View inserted Person_Interest data
-- SELECT * FROM Person_Interest;







-- Step 6: Update ages for specific users
UPDATE Person
SET age = age + 1
WHERE (firstName, lastName) IN (
    ('Chickie', 'Ourtic'),
    ('Winnie', 'Whines'),
    ('Edouard', 'Lorimer'),
    ('Courtney', 'Holley'),
    ('Melva', 'Lanham'),
    ('Isa', 'Slight'),
    ('Abbott', 'Fisbburne'),
    ('Reeta', 'Sammons')
);

-- Debugging: View updated ages
-- SELECT firstName, lastName, age 
-- FROM Person 
-- WHERE (firstName, lastName) IN (
--     ('Chickie', 'Ourtic'),
--     ('Winnie', 'Whines'),
--     ('Edouard', 'Lorimer'),
--     ('Courtney', 'Holley'),
--     ('Melva', 'Lanham'),
--     ('Isa', 'Slight'),
--     ('Abbott', 'Fisbburne'),
--     ('Reeta', 'Sammons')
-- );






-- Step 7: Delete accounts for specific users
DELETE FROM Person_Interest
WHERE person_id IN (
    SELECT id
    FROM Person
    WHERE (firstName, lastName) IN (('Hilton', 'O''Hanley'), ('Alanna', 'Spino'))
);

DELETE FROM Person
WHERE (firstName, lastName) IN (('Hilton', 'O''Hanley'), ('Alanna', 'Spino'));

-- Debugging: Check if users were deleted
-- SELECT * FROM Person WHERE (firstName, lastName) IN (('Hilton', 'O''Hanley'), ('Alanna', 'Spino'));
-- SELECT * FROM Person_Interest WHERE person_id NOT IN (SELECT id FROM Person);







-- Step 8: SELECT statements for business analysis

-- Get all names of people using the application
SELECT firstName, lastName
FROM Person;

-- Debugging: Count total number of people
-- SELECT COUNT(*) FROM Person;






-- Find people living in Nashville, TN
SELECT p.firstName, p.lastName, l.city, l.state
FROM Person p
JOIN Location l ON p.location_id = l.id
WHERE l.city = 'Nashville' AND l.state = 'Tennessee';

-- Debugging: Count people in Nashville, TN
-- SELECT COUNT(*) 
-- FROM Person p
-- JOIN Location l ON p.location_id = l.id
-- WHERE l.city = 'Nashville' AND l.state = 'Tennessee';







-- Count people in each city
SELECT l.city, COUNT(*) as count
FROM Person p
JOIN Location l ON p.location_id = l.id
GROUP BY l.city;

-- Debugging: Sum of all counts to ensure it matches total number of people
-- SELECT SUM(count) 
-- FROM (
--     SELECT l.city, COUNT(*) as count
--     FROM Person p
--     JOIN Location l ON p.location_id = l.id
--     GROUP BY l.city
-- ) as city_counts;





-- Count people interested in each interest
SELECT i.title, COUNT(*) as count
FROM Person_Interest pi
JOIN Interest i ON pi.interest_id = i.id
GROUP BY i.title;

-- Debugging: Sum of all counts to ensure it matches total number of person-interest relationships
-- SELECT COUNT(*) FROM Person_Interest;





-- Find people in Nashville interested in programming
SELECT p.firstName, p.lastName, l.city, l.state, i.title
FROM Person p
JOIN Location l ON p.location_id = l.id
JOIN Person_Interest pi ON p.id = pi.person_id
JOIN Interest i ON pi.interest_id = i.id
WHERE l.city = 'Nashville' AND l.state = 'Tennessee' AND i.title = 'Programming';

-- Debugging: Count people in Nashville interested in programming
-- SELECT COUNT(DISTINCT p.id)
-- FROM Person p
-- JOIN Location l ON p.location_id = l.id
-- JOIN Person_Interest pi ON p.id = pi.person_id
-- JOIN Interest i ON pi.interest_id = i.id
-- WHERE l.city = 'Nashville' AND l.state = 'Tennessee' AND i.title = 'Programming';




-- OPTIONAL BONUS: Group people by specified age ranges: 20-30, 30-40, 40-50
SELECT
    CASE
        WHEN age >= 20 AND age <= 30 THEN '20-30'
        WHEN age > 30 AND age <= 40 THEN '30-40'
        WHEN age > 40 AND age <= 50 THEN '40-50'
        ELSE 'Other'
    END AS range,
    COUNT(*) as count
FROM Person
GROUP BY range
ORDER BY range;

