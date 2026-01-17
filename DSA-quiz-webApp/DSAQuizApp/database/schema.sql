-- DSA Quiz Application Database Schema

CREATE DATABASE IF NOT EXISTS dsa_quiz_db;
USE dsa_quiz_db;

-- Users table for authentication
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- DSA Topics
CREATE TABLE topics (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    icon VARCHAR(50) DEFAULT 'fas fa-code'
);

-- Questions for each topic
CREATE TABLE questions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    topic_id INT NOT NULL,
    question_text TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_answer CHAR(1) NOT NULL,
    difficulty ENUM('easy', 'medium', 'hard') DEFAULT 'medium',
    FOREIGN KEY (topic_id) REFERENCES topics(id)
);

-- Quiz scores
CREATE TABLE scores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    topic_id INT NOT NULL,
    score INT NOT NULL,
    total_questions INT NOT NULL,
    percentage DECIMAL(5,2) NOT NULL,
    completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (topic_id) REFERENCES topics(id)
);

-- Insert sample topics
INSERT INTO topics (name, description, icon) VALUES
('Arrays', 'Array manipulation and algorithms', 'fas fa-list'),
('Linked Lists', 'Singly and doubly linked lists', 'fas fa-link'),
('Stacks & Queues', 'LIFO and FIFO data structures', 'fas fa-layer-group'),
('Trees', 'Binary trees, BST, and tree traversal', 'fas fa-sitemap'),
('Graphs', 'Graph algorithms and traversal', 'fas fa-project-diagram'),
('Sorting', 'Various sorting algorithms', 'fas fa-sort'),
('Searching', 'Linear and binary search', 'fas fa-search'),
('Dynamic Programming', 'Optimization problems', 'fas fa-chart-line');

-- Insert sample questions for Arrays
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(1, 'What is the time complexity of accessing an element in an array by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n²)', 'a', 'easy'),
(1, 'Which operation is NOT efficient in arrays?', 'Random access', 'Insertion at beginning', 'Accessing by index', 'Memory allocation', 'b', 'medium'),
(1, 'What is the space complexity of an array of size n?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'c', 'easy');

-- Insert sample questions for Linked Lists
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(2, 'What is the time complexity of inserting at the beginning of a linked list?', 'O(1)', 'O(n)', 'O(log n)', 'O(n²)', 'a', 'easy'),
(2, 'Which is an advantage of linked lists over arrays?', 'Random access', 'Cache locality', 'Dynamic size', 'Less memory usage', 'c', 'medium'),
(2, 'In a singly linked list, how do you traverse backwards?', 'Use prev pointer', 'Not possible', 'Use index', 'Use recursion', 'b', 'easy');

-- Insert sample questions for Stacks & Queues
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(3, 'Stack follows which principle?', 'FIFO', 'LIFO', 'Random', 'Priority', 'b', 'easy'),
(3, 'Queue follows which principle?', 'FIFO', 'LIFO', 'Random', 'Priority', 'a', 'easy'),
(3, 'What happens when you try to pop from an empty stack?', 'Returns null', 'Stack underflow', 'Returns 0', 'Creates new element', 'b', 'medium');