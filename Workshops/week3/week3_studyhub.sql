-- Week 3 Workshop: StudyHub Database (Student Learning Resource Platform)
-- Database: np02cs4a250075

-- 1. CREATE TABLES
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(120) NOT NULL,
    description TEXT,
    level VARCHAR(40) NOT NULL,
    duration_label VARCHAR(40) NOT NULL,
    weeks INT NOT NULL
);

CREATE TABLE resources (
    resource_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NULL,
    title VARCHAR(140) NOT NULL,
    resource_type VARCHAR(40) NOT NULL,
    url VARCHAR(255) NOT NULL,
    CONSTRAINT fk_resources_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE SET NULL
);

-- 2. INSERT SAMPLE DATA
INSERT INTO courses (title, description, level, duration_label, weeks) VALUES
('PHP & Web Basics', 'Core PHP arrays, functions, and server deployment.', 'Beginner', '6 weeks', 6),
('SQL & Database Design', 'Relational schema, normalization, joins, and views.', 'Beginner', '4 weeks', 4),
('Full Stack Architecture', 'End-to-end app design and API workflows.', 'Intermediate', '8 weeks', 8);

INSERT INTO resources (course_id, title, resource_type, url) VALUES
(1, 'PHP Arrays & Functions Guide', 'Notes', 'https://example.com/php-arrays'),
(1, 'Week 2 Lab Starter', 'Lab', 'https://example.com/week2-lab'),
(2, 'Normalization 1NF-3NF Slides', 'Slides', 'https://example.com/3nf-slides'),
(NULL, 'General Study Tips & Checklist', 'Notes', 'https://example.com/study-tips');

-- 3. INNER JOIN (only matching courses and resources)
SELECT r.title AS resource_title, r.resource_type, c.title AS course_title, c.level
FROM resources r
INNER JOIN courses c ON r.course_id = c.course_id;

-- 4. LEFT JOIN (keeps all courses even if they have no resources)
SELECT c.title AS course_title, r.title AS resource_title, r.resource_type
FROM courses c
LEFT JOIN resources r ON c.course_id = r.course_id;

-- 5. CREATE VIEW and test it
CREATE VIEW course_resources_view AS
SELECT c.course_id, c.title AS course_title, c.level, r.title AS resource_title, r.resource_type
FROM courses c
INNER JOIN resources r ON c.course_id = r.course_id;

SELECT * FROM course_resources_view;

-- 6. GROUP BY with aggregate functions (COUNT and SUM)
SELECT level, COUNT(*) AS total_courses, SUM(weeks) AS total_weeks
FROM courses
GROUP BY level;

-- 7. CTE (Common Table Expression)
WITH ResourceCounts AS (
    SELECT course_id, COUNT(*) AS resource_count
    FROM resources
    WHERE course_id IS NOT NULL
    GROUP BY course_id
)
SELECT c.title AS course_title, COALESCE(rc.resource_count, 0) AS resource_count
FROM courses c
LEFT JOIN ResourceCounts rc ON c.course_id = rc.course_id;
