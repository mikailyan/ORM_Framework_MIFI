INSERT INTO users (id, name, email, role, created_at, updated_at)
VALUES
    (1, 'Alice Teacher', 'alice@edu.com', 'TEACHER', now(), now()),
    (2, 'Bob Student', 'bob@edu.com', 'STUDENT', now(), now()),
    (3, 'Charlie Student', 'charlie@edu.com', 'STUDENT', now(), now());

INSERT INTO profiles (id, user_id, bio, avatar_url, created_at, updated_at)
VALUES
    (1, 1, 'Teacher of backend development', NULL, now(), now()),
    (2, 2, 'Student learning Java', NULL, now(), now()),
    (3, 3, 'Second student', NULL, now(), now());

INSERT INTO categories (id, name, created_at, updated_at)
VALUES (1, 'Programming', now(), now());

INSERT INTO courses (id, title, description, category_id, teacher_id, created_at, updated_at)
VALUES (1, 'Java Fundamentals', 'Intro course for beginners', 1, 1, now(), now());

INSERT INTO modules (id, course_id, title, order_index, created_at, updated_at)
VALUES (1, 1, 'Basics of Java', 1, now(), now());

INSERT INTO lessons (id, module_id, title, content, created_at, updated_at)
VALUES (1, 1, 'Variables and Data Types', 'Introduction to variables', now(), now());

INSERT INTO assignments (id, lesson_id, title, description, max_score, created_at, updated_at)
VALUES (1, 1, 'Homework #1', 'Write a Java program with variables', 100, now(), now());

INSERT INTO enrollments (id, student_id, course_id, status, enrol_date, created_at, updated_at)
VALUES
    (1, 2, 1, 'ACTIVE', now(), now(), now()),
    (2, 3, 1, 'ACTIVE', now(), now(), now());

INSERT INTO quizzes (id, module_id, title, created_at, updated_at)
VALUES (1, 1, 'Java Basics Quiz', now(), now());

INSERT INTO questions (id, quiz_id, text, type, created_at, updated_at)
VALUES (1, 1, 'Which keyword defines a class in Java?', 'SINGLE_CHOICE', now(), now());

INSERT INTO answer_options (id, question_id, text, is_correct, created_at, updated_at)
VALUES
    (1, 1, 'function', false, now(), now()),
    (2, 1, 'def', false, now(), now()),
    (3, 1, 'class', true, now(), now());

SELECT setval('users_id_seq', (SELECT MAX(id) FROM users), true);

SELECT setval('profiles_id_seq', (SELECT MAX(id) FROM profiles), true);

SELECT setval('categories_id_seq', (SELECT MAX(id) FROM categories), true);

SELECT setval('courses_id_seq', (SELECT MAX(id) FROM courses), true);

SELECT setval('modules_id_seq', (SELECT MAX(id) FROM modules), true);

SELECT setval('lessons_id_seq', (SELECT MAX(id) FROM lessons), true);

SELECT setval('assignments_id_seq', (SELECT MAX(id) FROM assignments), true);

SELECT setval('enrollments_id_seq', (SELECT MAX(id) FROM enrollments), true);

SELECT setval('quizzes_id_seq', (SELECT MAX(id) FROM quizzes), true);

SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions), true);

SELECT setval('answer_options_id_seq', (SELECT MAX(id) FROM answer_options), true);