-- Additional Questions for DSA Quiz

-- Arrays (topic_id = 1)
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(1, 'What is the time complexity of inserting an element at the end of an array?', 'O(1)', 'O(n)', 'O(log n)', 'O(n²)', 'a', 'easy'),
(1, 'Which operation in an array has the worst time complexity?', 'Accessing by index', 'Insertion at end', 'Insertion at beginning', 'Linear search', 'c', 'medium'),
(1, 'In C/C++, what happens when you access an array out of bounds?', 'Array expands automatically', 'Compiler error', 'Undefined behavior', 'Returns null', 'c', 'medium'),
(1, 'What is cache locality in arrays?', 'Elements stored randomly', 'Elements stored contiguously', 'Elements stored in hash table', 'Elements stored in linked list', 'b', 'hard'),
(1, 'What is the space complexity of creating a 2D array of size n×n?', 'O(n)', 'O(n²)', 'O(2n)', 'O(n log n)', 'b', 'medium');

-- Linked Lists (topic_id = 2)
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(2, 'What is the time complexity of deleting a node from end of singly linked list?', 'O(1)', 'O(n)', 'O(log n)', 'O(n²)', 'b', 'medium'),
(2, 'How do you detect a cycle in a linked list?', 'Using stack', 'Using hash table', 'Floyd cycle detection', 'Binary search', 'c', 'hard'),
(2, 'What is a self-referential structure?', 'Array with self as element', 'Structure containing pointer to same type', 'Binary tree', 'Stack implementation', 'b', 'medium'),
(2, 'Which linked list operation is more efficient than arrays?', 'Random access', 'Insertion at beginning', 'Binary search', 'Sorting', 'b', 'easy'),
(2, 'What is the main disadvantage of a doubly linked list?', 'Slower traversal', 'Extra memory for prev pointer', 'Cannot traverse backwards', 'No random access', 'b', 'medium');

-- Stacks & Queues (topic_id = 3)
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(3, 'What is the time complexity of enqueue operation in a queue?', 'O(1)', 'O(n)', 'O(log n)', 'O(n²)', 'a', 'easy'),
(3, 'Which data structure is used in undo operation of text editors?', 'Queue', 'Stack', 'Array', 'Tree', 'b', 'medium'),
(3, 'In a circular queue, what is the condition for queue being empty?', 'front = rear', 'front = -1', 'rear = -1', 'front = null', 'a', 'medium'),
(3, 'What is priority queue?', 'FIFO structure', 'LIFO structure', 'Heap implementation', 'Elements with priority', 'd', 'medium'),
(3, 'Which sorting algorithm can be implemented using a stack?', 'Quick sort', 'Merge sort', 'Bubble sort', 'Selection sort', 'a', 'hard');

-- Trees (topic_id = 4)
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(4, 'What is the height of a complete binary tree with n nodes?', 'log n', 'n/2', 'n', 'sqrt(n)', 'a', 'medium'),
(4, 'Which traversal visits root after left and right subtrees?', 'Preorder', 'Inorder', 'Postorder', 'Level order', 'c', 'easy'),
(4, 'What makes a binary tree balanced?', 'Equal nodes in left and right', 'Height difference ≤ 1', 'All levels filled', 'Perfect binary tree', 'b', 'medium'),
(4, 'What is the time complexity of deleting a node in BST?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'b', 'medium'),
(4, 'Which tree traversal is used in expression evaluation?', 'Preorder', 'Inorder', 'Postorder', 'Level order', 'c', 'hard');

-- Graphs (topic_id = 5)
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(5, 'What is the space complexity of adjacency matrix?', 'O(V)', 'O(E)', 'O(V+E)', 'O(V²)', 'd', 'medium'),
(5, 'Which algorithm finds shortest path in unweighted graph?', 'DFS', 'BFS', 'Dijkstra', 'Floyd-Warshall', 'b', 'medium'),
(5, 'What is a minimum spanning tree?', 'Shortest path tree', 'Tree with minimum height', 'Tree with minimum edges', 'Tree connecting all vertices with minimum weight', 'd', 'hard'),
(5, 'Which is NOT a graph traversal algorithm?', 'DFS', 'BFS', 'Quicksort', 'Topological sort', 'c', 'easy'),
(5, 'What is the chromatic number of a graph?', 'Number of vertices', 'Number of edges', 'Minimum colors needed', 'Maximum degree', 'c', 'hard');

-- Sorting (topic_id = 6)
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(6, 'Which sorting algorithm is most efficient for small arrays?', 'Quick sort', 'Merge sort', 'Insertion sort', 'Heap sort', 'c', 'medium'),
(6, 'What is the space complexity of merge sort?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'c', 'medium'),
(6, 'Which sorting algorithm has best-case time complexity of O(n)?', 'Quick sort', 'Bubble sort', 'Insertion sort', 'Selection sort', 'c', 'medium'),
(6, 'What is the average case time complexity of quicksort?', 'O(n)', 'O(n log n)', 'O(n²)', 'O(log n)', 'b', 'medium'),
(6, 'Which sorting algorithm is always O(n log n)?', 'Quicksort', 'Merge sort', 'Insertion sort', 'Bubble sort', 'b', 'hard');

-- Searching (topic_id = 7)
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(7, 'When is binary search NOT applicable?', 'Sorted array', 'Unsorted array', 'Sorted linked list', 'Binary search tree', 'b', 'easy'),
(7, 'What is interpolation search best suited for?', 'Random data', 'Sorted data', 'Uniformly distributed data', 'Linked lists', 'c', 'hard'),
(7, 'What is the time complexity of jump search?', 'O(√n)', 'O(log n)', 'O(n)', 'O(n log n)', 'a', 'medium'),
(7, 'Which search algorithm uses hashing?', 'Linear search', 'Binary search', 'Direct access search', 'Exponential search', 'c', 'medium'),
(7, 'What is the space complexity of binary search?', 'O(1)', 'O(log n)', 'O(n)', 'O(n²)', 'a', 'medium');

-- Dynamic Programming (topic_id = 8)
INSERT INTO questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty) VALUES
(8, 'What are the two main properties of Dynamic Programming?', 'Sorting and Searching', 'Optimal Substructure and Overlapping Subproblems', 'Recursion and Iteration', 'Greedy and Divide-and-Conquer', 'b', 'medium'),
(8, 'Which problem cannot be solved using Dynamic Programming?', 'Longest Common Subsequence', 'Traveling Salesman', 'Matrix Chain Multiplication', 'Finding Prime Numbers', 'd', 'hard'),
(8, 'What is the purpose of memoization in DP?', 'Reduce time complexity', 'Reduce space complexity', 'Sort the input', 'Create recursion', 'a', 'medium'),
(8, 'Which approach is NOT used in Dynamic Programming?', 'Top-down', 'Bottom-up', 'Randomized', 'Tabulation', 'c', 'medium'),
(8, 'What is the difference between recursion and DP?', 'DP is always faster', 'DP stores subproblem results', 'DP uses less memory', 'No difference', 'b', 'hard');