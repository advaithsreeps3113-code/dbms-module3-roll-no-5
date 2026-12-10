
CREATE DATABASE library_db;

USE library_db;
-- TASK 2: Create tables

CREATE TABLE branches (
    branch_id VARCHAR(5) PRIMARY KEY,
    branch_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE members (
    mem_id VARCHAR(5) PRIMARY KEY,
    mem_name VARCHAR(50),
    branch_id VARCHAR(5),
    referred_by VARCHAR(5),
    annual_fee INT,
    city VARCHAR(50),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id),
    FOREIGN KEY (referred_by) REFERENCES members(mem_id)
);

CREATE TABLE books (
    book_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(100),
    branch_id VARCHAR(5),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE loans (
    mem_id VARCHAR(5),
    book_id VARCHAR(5),
    days_borrowed INT,
    PRIMARY KEY (mem_id, book_id),
    FOREIGN KEY (mem_id) REFERENCES members(mem_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);
-- TASK 3: Insert records

INSERT INTO branches VALUES
('B01', 'Main Library Block A', 'Kochi'),
('B02', 'Science Library Block B', 'Thrissur'),
('B03', 'Law Library Block C', 'Kottayam'),
('B04', 'Digital Library Block D', 'Aluva'),
('B05', 'Archives Block E', 'Kochi');

INSERT INTO members VALUES
('M201', 'Nisha', 'B01', NULL, 1200, 'Kochi'),
('M203', 'Pooja', 'B02', NULL, 1000, 'Kottayam'),
('M202', 'Omar', 'B01', 'M201', 800, 'Thrissur'),
('M204', 'Qadir', 'B03', 'M203', 600, 'Kochi'),
('M205', 'Riya', 'B03', 'M204', 900, 'Aluva'),
('M206', 'Sanjay', NULL, 'M201', 500, 'Kochi');

INSERT INTO books VALUES
('BK01', 'Database Systems', 'B01'),
('BK02', 'Constitutional Law', 'B03'),
('BK03', 'Quantum Physics', 'B02'),
('BK04', 'Digital Archiving', 'B05');

INSERT INTO loans VALUES
('M201', 'BK01', 14),
('M202', 'BK01', 10),
('M203', 'BK03', 21),
('M204', 'BK02', 7),
('M206', 'BK04', 5);
-- TASK 4: INNER JOIN

SELECT m.mem_id, m.mem_name, b.branch_name
FROM members m
INNER JOIN branches b
ON m.branch_id = b.branch_id;
-- TASK 5: LEFT JOIN

SELECT m.mem_id, m.mem_name, b.branch_name
FROM members m
LEFT JOIN branches b
ON m.branch_id = b.branch_id;
-- TASK 6: RIGHT JOIN

SELECT m.mem_id, m.mem_name, b.branch_name
FROM members m
RIGHT JOIN branches b
ON m.branch_id = b.branch_id;
-- TASK 7: FULL OUTER JOIN using UNION

SELECT m.mem_id, m.mem_name, b.branch_name
FROM members m
LEFT JOIN branches b
ON m.branch_id = b.branch_id

UNION

SELECT m.mem_id, m.mem_name, b.branch_name
FROM members m
RIGHT JOIN branches b
ON m.branch_id = b.branch_id;
-- TASK 8: SELF JOIN

SELECT m.mem_name AS Member,
       r.mem_name AS Referred_By
FROM members m
LEFT JOIN members r
ON m.referred_by = r.mem_id;
-- TASK 9: CROSS JOIN

SELECT b.branch_name, bk.title
FROM branches b
CROSS JOIN books bk;
-- TASK 10: Subquery in WHERE

SELECT mem_name, annual_fee
FROM members
WHERE annual_fee > (
    SELECT AVG(annual_fee)
    FROM members
);
-- TASK 11: Subquery in FROM

SELECT b.branch_name, avg_fee
FROM (
    SELECT branch_id, AVG(annual_fee) AS avg_fee
    FROM members
    WHERE branch_id IS NOT NULL
    GROUP BY branch_id
) AS branch_avg
JOIN branches b
ON branch_avg.branch_id = b.branch_id
WHERE avg_fee > 800;
SELECT b.branch_name,
       (SELECT COUNT(*)
        FROM members m
        WHERE m.branch_id = b.branch_id) AS member_count
FROM branches b;
SELECT m.mem_name, m.branch_id, m.annual_fee
FROM members m
WHERE m.branch_id IS NOT NULL
AND m.annual_fee > (
    SELECT AVG(m2.annual_fee)
    FROM members m2
    WHERE m2.branch_id = m.branch_id
);
SELECT branch_name
FROM branches b
WHERE EXISTS (
    SELECT 1
    FROM members m
    WHERE m.branch_id = b.branch_id
);
SELECT branch_name
FROM branches b
WHERE NOT EXISTS (
    SELECT 1
    FROM members m
    WHERE m.branch_id = b.branch_id
);
SELECT mem_name, annual_fee
FROM members
WHERE annual_fee > ANY (
    SELECT annual_fee
    FROM members
    WHERE branch_id = 'B03'
);
SELECT mem_name, annual_fee
FROM members
WHERE annual_fee > ALL (
    SELECT annual_fee
    FROM members
    WHERE branch_id = 'B03'
);
SELECT branch_id FROM members WHERE branch_id IS NOT NULL
UNION
SELECT branch_id FROM books;
SELECT branch_id FROM members WHERE branch_id IS NOT NULL
UNION ALL
SELECT branch_id FROM books;
SELECT branch_id FROM members WHERE branch_id IS NOT NULL
INTERSECT
SELECT branch_id FROM books;
SELECT branch_id FROM members WHERE branch_id IS NOT NULL
EXCEPT
SELECT branch_id FROM books;