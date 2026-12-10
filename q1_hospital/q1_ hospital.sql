-- DBMS MODULE 3 ASSIGNMENT
-- QUESTION 1: HOSPITAL MANAGEMENT

-- TASK 1: Create and select database
CREATE DATABASE hospital_db;
USE hospital_db;

-- TASK 2: Create tables

CREATE TABLE departments (
    dept_id VARCHAR(5) PRIMARY KEY,
    dept_name VARCHAR(50),
    floor_no INT
);

CREATE TABLE doctors (
    doc_id VARCHAR(5) PRIMARY KEY,
    doc_name VARCHAR(50),
    dept_id VARCHAR(5),
    senior_id VARCHAR(5),
    consult_fee INT,
    city VARCHAR(50),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (senior_id) REFERENCES doctors(doc_id)
);

CREATE TABLE camps (
    camp_id VARCHAR(5) PRIMARY KEY,
    camp_name VARCHAR(100),
    dept_id VARCHAR(5),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE doctor_camp (
    doc_id VARCHAR(5),
    camp_id VARCHAR(5),
    hours INT,
    PRIMARY KEY (doc_id, camp_id),
    FOREIGN KEY (doc_id) REFERENCES doctors(doc_id),
    FOREIGN KEY (camp_id) REFERENCES camps(camp_id)
);

-- TASK 3: Insert records

INSERT INTO departments VALUES
('D01', 'Cardiology', 1),
('D02', 'Orthopedics', 2),
('D03', 'Pediatrics', 3),
('D04', 'Radiology', 4),
('D05', 'Neurology', 5);

INSERT INTO doctors VALUES
('DR01', 'Meera', 'D01', NULL, 900, 'Kochi'),
('DR02', 'Rahul', 'D01', 'DR01', 700, 'Thrissur'),
('DR03', 'Sneha', 'D02', NULL, 800, 'Kottayam'),
('DR04', 'Arjun', 'D03', 'DR03', 600, 'Kochi'),
('DR05', 'Tina', 'D03', 'DR04', 650, 'Aluva'),
('DR06', 'Imran', NULL, 'DR01', 500, 'Kochi');

INSERT INTO camps VALUES
('CP01', 'Cardiac Checkup Camp', 'D01'),
('CP02', 'Bone Density Camp', 'D02'),
('CP03', 'Child Vaccination Drive', 'D03'),
('CP04', 'Brain Health Study', 'D05');

INSERT INTO doctor_camp VALUES
('DR01', 'CP01', 10),
('DR02', 'CP01', 8),
('DR03', 'CP02', 12),
('DR04', 'CP03', 15),
('DR06', 'CP04', 6);
-- TASK 4: INNER JOIN
SELECT d.doc_id, d.doc_name, dep.dept_name
FROM doctors d
INNER JOIN departments dep
ON d.dept_id = dep.dept_id;

-- TASK 5: LEFT JOIN
SELECT d.doc_id, d.doc_name, dep.dept_name
FROM doctors d
LEFT JOIN departments dep
ON d.dept_id = dep.dept_id;

-- TASK 6: RIGHT JOIN
SELECT d.doc_id, d.doc_name, dep.dept_name
FROM doctors d
RIGHT JOIN departments dep
ON d.dept_id = dep.dept_id;

-- TASK 7: FULL OUTER JOIN (using UNION)
SELECT d.doc_id, d.doc_name, dep.dept_name
FROM doctors d
LEFT JOIN departments dep
ON d.dept_id = dep.dept_id
UNION
SELECT d.doc_id, d.doc_name, dep.dept_name
FROM doctors d
RIGHT JOIN departments dep
ON d.dept_id = dep.dept_id;

-- TASK 8: SELF JOIN
SELECT d.doc_name AS Doctor,
       s.doc_name AS Senior
FROM doctors d
LEFT JOIN doctors s
ON d.senior_id = s.doc_id;

-- TASK 9: CROSS JOIN
SELECT dep.dept_name, c.camp_name
FROM departments dep
CROSS JOIN camps c;
-- TASK 10: Subquery in WHERE
SELECT doc_name, consult_fee
FROM doctors
WHERE consult_fee > (
    SELECT AVG(consult_fee)
    FROM doctors
);

-- TASK 11: Subquery in FROM
SELECT dept_id, avg_fee
FROM (
    SELECT dept_id, AVG(consult_fee) AS avg_fee
    FROM doctors
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
) AS dept_avg
WHERE avg_fee > 650;

-- TASK 12: Subquery in SELECT
SELECT dep.dept_name,
       (SELECT COUNT(*)
        FROM doctors d
        WHERE d.dept_id = dep.dept_id) AS doctor_count
FROM departments dep;

-- TASK 13: Correlated Subquery
SELECT d.doc_name, d.dept_id, d.consult_fee
FROM doctors d
WHERE d.dept_id IS NOT NULL
AND d.consult_fee > (
    SELECT AVG(d2.consult_fee)
    FROM doctors d2
    WHERE d2.dept_id = d.dept_id
);

-- TASK 14: EXISTS
SELECT dept_name
FROM departments dep
WHERE EXISTS (
    SELECT 1
    FROM doctors d
    WHERE d.dept_id = dep.dept_id
);

-- TASK 14: NOT EXISTS
SELECT dept_name
FROM departments dep
WHERE NOT EXISTS (
    SELECT 1
    FROM doctors d
    WHERE d.dept_id = dep.dept_id
);

-- TASK 15: ANY
SELECT doc_name, consult_fee
FROM doctors
WHERE consult_fee > ANY (
    SELECT consult_fee
    FROM doctors
    WHERE dept_id = 'D02'
);

-- TASK 16: ALL
SELECT doc_name, consult_fee
FROM doctors
WHERE consult_fee > ALL (
    SELECT consult_fee
    FROM doctors
    WHERE dept_id = 'D02'
);

-- TASK 17: UNION
SELECT dept_id FROM doctors WHERE dept_id IS NOT NULL
UNION
SELECT dept_id FROM camps;

-- TASK 17: UNION ALL
SELECT dept_id FROM doctors WHERE dept_id IS NOT NULL
UNION ALL
SELECT dept_id FROM camps;

-- TASK 17: INTERSECT
SELECT dept_id FROM doctors WHERE dept_id IS NOT NULL
INTERSECT
SELECT dept_id FROM camps;

-- TASK 17: EXCEPT
SELECT dept_id FROM doctors WHERE dept_id IS NOT NULL
EXCEPT
SELECT dept_id FROM camps;