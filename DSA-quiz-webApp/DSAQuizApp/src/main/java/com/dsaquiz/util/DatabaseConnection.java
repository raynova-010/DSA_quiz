package com.dsaquiz.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class DatabaseConnection {
    // H2 Database configuration for easy testing
    //private static final String URL = "jdbc:h2:mem:dsaquiz;DB_CLOSE_DELAY=-1;DB_CLOSE_ON_EXIT=FALSE";
   // private static final String USERNAME = "sa";
    //private static final String PASSWORD = "";
    
    // MySQL configuration (commented out for now)
     private static final String URL = "jdbc:mysql://localhost:3306/dsa_quiz_db";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "Rupali@05"; // Change this to your MySQL password
    
    static {
        try {
            //Class.forName("org.h2.Driver");
             //For MySQL: 
             Class.forName("com.mysql.cj.jdbc.Driver");
            initializeDatabase();
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
    
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
    
    private static void initializeDatabase() {
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement()) {
            
            // Create tables
            stmt.execute("CREATE TABLE IF NOT EXISTS users (" +
                "id INT PRIMARY KEY AUTO_INCREMENT," +
                "username VARCHAR(50) UNIQUE NOT NULL," +
                "email VARCHAR(100) UNIQUE NOT NULL," +
                "password VARCHAR(255) NOT NULL," +
                "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP" +
                ")");
            
            stmt.execute("CREATE TABLE IF NOT EXISTS topics (" +
                "id INT PRIMARY KEY AUTO_INCREMENT," +
                "name VARCHAR(100) NOT NULL," +
                "description TEXT," +
                "icon VARCHAR(50) DEFAULT 'fas fa-code'" +
                ")");
            
            stmt.execute("CREATE TABLE IF NOT EXISTS questions (" +
                "id INT PRIMARY KEY AUTO_INCREMENT," +
                "topic_id INT NOT NULL," +
                "question_text TEXT NOT NULL," +
                "option_a VARCHAR(255) NOT NULL," +
                "option_b VARCHAR(255) NOT NULL," +
                "option_c VARCHAR(255) NOT NULL," +
                "option_d VARCHAR(255) NOT NULL," +
                "correct_answer CHAR(1) NOT NULL," +
                "difficulty VARCHAR(10) DEFAULT 'medium'," +
                "FOREIGN KEY (topic_id) REFERENCES topics(id)" +
                ")");
            
            stmt.execute("CREATE TABLE IF NOT EXISTS scores (" +
                "id INT PRIMARY KEY AUTO_INCREMENT," +
                "user_id INT NOT NULL," +
                "topic_id INT NOT NULL," +
                "score INT NOT NULL," +
                "total_questions INT NOT NULL," +
                "percentage DECIMAL(5,2) NOT NULL," +
                "completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                "FOREIGN KEY (user_id) REFERENCES users(id)," +
                "FOREIGN KEY (topic_id) REFERENCES topics(id)" +
                ")");
            
            // Insert sample topics (only if not exists)
            stmt.execute("INSERT INTO topics (name, description, icon) " +
                "SELECT * FROM (VALUES " +
                "('Arrays', 'Array manipulation and algorithms', 'fas fa-list')," +
                "('Linked Lists', 'Singly and doubly linked lists', 'fas fa-link')," +
                "('Stacks & Queues', 'LIFO and FIFO data structures', 'fas fa-layer-group')," +
                "('Trees', 'Binary trees, BST, and tree traversal', 'fas fa-sitemap')," +
                "('Graphs', 'Graph algorithms and traversal', 'fas fa-project-diagram')," +
                "('Sorting', 'Various sorting algorithms', 'fas fa-sort')," +
                "('Searching', 'Linear and binary search', 'fas fa-search')," +
                "('Dynamic Programming', 'Optimization problems', 'fas fa-chart-line')" +
                ") AS tmp WHERE NOT EXISTS (SELECT 1 FROM topics)");
            
            // Insert sample questions (only if not exists)
            stmt.execute("INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) " +
                "SELECT * FROM (VALUES " +
                // Arrays questions
                "(1, 'What is the time complexity of accessing an element in an array by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n²)', 'a', 'easy')," +
                "(1, 'Which operation is NOT efficient in arrays?', 'Random access', 'Insertion at beginning', 'Accessing by index', 'Memory allocation', 'b', 'medium')," +
                "(1, 'What is the space complexity of an array of size n?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'c', 'easy')," +
                "(1, 'What is the worst-case time complexity of finding an element in an unsorted array?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'c', 'medium')," +
                "(1, 'In a 2D array, how is arr[i][j] typically stored in memory?', 'Row-major order', 'Column-major order', 'Random order', 'Depends on language', 'a', 'medium')," +
                // Linked Lists questions
                "(2, 'What is the time complexity of inserting at the beginning of a linked list?', 'O(1)', 'O(n)', 'O(log n)', 'O(n²)', 'a', 'easy')," +
                "(2, 'Which is an advantage of linked lists over arrays?', 'Random access', 'Cache locality', 'Dynamic size', 'Less memory usage', 'c', 'medium')," +
                "(2, 'In a singly linked list, how do you traverse backwards?', 'Use prev pointer', 'Not possible', 'Use index', 'Use recursion', 'b', 'easy')," +
                "(2, 'What is the space complexity of a linked list with n nodes?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'c', 'easy')," +
                "(2, 'Which operation is efficient in a doubly linked list but not in singly linked list?', 'Insert at beginning', 'Delete a node given its pointer', 'Traverse forward', 'Find middle element', 'b', 'medium')," +
                // Stacks & Queues questions
                "(3, 'Stack follows which principle?', 'FIFO', 'LIFO', 'Random', 'Priority', 'b', 'easy')," +
                "(3, 'Queue follows which principle?', 'FIFO', 'LIFO', 'Random', 'Priority', 'a', 'easy')," +
                "(3, 'What happens when you try to pop from an empty stack?', 'Returns null', 'Stack underflow', 'Returns 0', 'Creates new element', 'b', 'medium')," +
                "(3, 'Which of these applications uses stack?', 'BFS traversal', 'Function calls', 'Print queue', 'Process scheduling', 'b', 'easy')," +
                "(3, 'In a circular queue, when is the queue considered full?', 'rear = front', '(rear+1)%size = front', 'rear > front', 'front = 0', 'b', 'medium')," +
                // Trees questions
                "(4, 'What is the maximum number of nodes in a binary tree of height h?', '2^h', '2^h - 1', '2^(h+1) - 1', 'h + 1', 'c', 'medium')," +
                "(4, 'In a BST, what is the time complexity of search operation in average case?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'b', 'easy')," +
                "(4, 'Which traversal gives nodes in sorted order for a BST?', 'Preorder', 'Inorder', 'Postorder', 'Level order', 'b', 'easy')," +
                "(4, 'What is the minimum number of nodes in an AVL tree of height h?', 'h', 'h+1', 'Fibonacci(h+2)', '2^h', 'c', 'hard')," +
                "(4, 'In which case does BST degenerate to a linked list?', 'Random insertion', 'Sorted insertion', 'Reverse sorted insertion', 'Both B and C', 'd', 'medium')," +
                // Graphs questions
                "(5, 'What is the time complexity of DFS traversal?', 'O(V)', 'O(E)', 'O(V + E)', 'O(V * E)', 'c', 'medium')," +
                "(5, 'Which data structure is typically used for BFS?', 'Stack', 'Queue', 'Priority Queue', 'Array', 'b', 'easy')," +
                "(5, 'In an undirected graph with V vertices, what is the maximum number of edges?', 'V', 'V-1', 'V(V-1)/2', 'V²', 'c', 'medium')," +
                "(5, 'Dijkstra algorithm is used for?', 'Minimum spanning tree', 'Shortest path from single source', 'Detecting cycles', 'Topological sorting', 'b', 'medium')," +
                "(5, 'Which algorithm can detect negative weight cycles?', 'Dijkstra', 'Bellman-Ford', 'Floyd-Warshall', 'Both B and C', 'd', 'hard')," +
                // Sorting questions
                "(6, 'What is the best-case time complexity of QuickSort?', 'O(n)', 'O(n log n)', 'O(n²)', 'O(log n)', 'b', 'medium')," +
                "(6, 'Which sorting algorithm is stable?', 'QuickSort', 'HeapSort', 'MergeSort', 'Selection Sort', 'c', 'easy')," +
                "(6, 'What is the space complexity of MergeSort?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'c', 'medium')," +
                "(6, 'Which sorting algorithm performs best on nearly sorted arrays?', 'QuickSort', 'MergeSort', 'Insertion Sort', 'Heap Sort', 'c', 'medium')," +
                "(6, 'What is the worst-case time complexity of Bubble Sort?', 'O(n)', 'O(n log n)', 'O(n²)', 'O(n³)', 'c', 'easy')," +
                // Searching questions
                "(7, 'What is the time complexity of binary search?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'b', 'easy')," +
                "(7, 'Binary search can be applied on?', 'Sorted arrays only', 'Unsorted arrays only', 'Both sorted and unsorted', 'Linked lists only', 'a', 'easy')," +
                "(7, 'What is the worst-case time complexity of linear search?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'c', 'easy')," +
                "(7, 'In binary search, if the element is not found, where does the search terminate?', 'At the middle', 'When low > high', 'At the end', 'Never terminates', 'b', 'medium')," +
                "(7, 'Which search technique is best for searching in a hash table?', 'Linear search', 'Binary search', 'Hashing', 'Interpolation search', 'c', 'medium')," +
                // Dynamic Programming questions
                "(8, 'What is the key principle behind dynamic programming?', 'Divide and conquer', 'Greedy choice', 'Optimal substructure', 'Backtracking', 'c', 'medium')," +
                "(8, 'Which technique does dynamic programming use to avoid recomputation?', 'Recursion', 'Memoization', 'Iteration', 'Hashing', 'b', 'easy')," +
                "(8, 'Fibonacci sequence calculation using DP has time complexity?', 'O(1)', 'O(log n)', 'O(n)', 'O(2^n)', 'c', 'easy')," +
                "(8, 'Which problem is NOT typically solved using DP?', 'Longest Common Subsequence', 'Knapsack Problem', 'Tower of Hanoi', 'Edit Distance', 'c', 'medium')," +
                "(8, 'What is the space complexity of the standard DP solution for Fibonacci?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'c', 'medium')" +
                ") AS tmp WHERE NOT EXISTS (SELECT 1 FROM questions)");
            
            System.out.println("Database initialized successfully with sample data!");
            
        } catch (SQLException e) {
            System.err.println("Error initializing database: " + e.getMessage());
        }
    }
}