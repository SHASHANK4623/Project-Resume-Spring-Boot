-- Clear old data to avoid duplicates
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE problem_solutions;
TRUNCATE TABLE submissions;
TRUNCATE TABLE problems;
TRUNCATE TABLE users;
SET FOREIGN_KEY_CHECKS = 1;

-- Insert sample problems
INSERT INTO problems (title, difficulty, description, tags, sample_input, sample_output) VALUES
('Two Sum', 'EASY', 'Given an array of integers nums and an integer target, return indices of the two numbers such that they add up to target.', 'Array,Hash Table', 'nums = [2,7,11,15], target = 9', '[0,1]'),
('Reverse Linked List', 'EASY', 'Given the head of a singly linked list, reverse the list, and return the reversed list.', 'Linked List,Recursion', 'head = [1,2,3,4,5]', '[5,4,3,2,1]'),
('Binary Tree Inorder Traversal', 'MEDIUM', 'Given the root of a binary tree, return the inorder traversal of its nodes values.', 'Tree,DFS,Binary Tree', 'root = [1,null,2,3]', '[1,3,2]'),
('Maximum Subarray', 'MEDIUM', 'Given an integer array nums, find the contiguous subarray which has the largest sum and return its sum.', 'Array,Dynamic Programming', 'nums = [-2,1,-3,4,-1,2,1,-5,4]', '6'),
('Merge k Sorted Lists', 'HARD', 'You are given an array of k linked-lists lists, each linked-list is sorted in ascending order. Merge all the linked-lists into one sorted linked-list and return it.', 'Linked List,Divide and Conquer,Heap', 'lists = [[1,4,5],[1,3,4],[2,6]]', '[1,1,2,3,4,4,5,6]'),
('Valid Parentheses', 'EASY', 'Given a string s containing just the characters (, ), {, }, [ and ], determine if the input string is valid.', 'String,Stack', 's = "()[]{}"', 'true'),
('Longest Palindromic Substring', 'MEDIUM', 'Given a string s, return the longest palindromic substring in s.', 'String,Dynamic Programming', 's = "babad"', '"bab"'),
('Trapping Rain Water', 'HARD', 'Given n non-negative integers representing an elevation map where the width of each bar is 1, compute how much water it can trap after raining.', 'Array,Two Pointers,Dynamic Programming', 'height = [0,1,0,2,1,0,1,3,2,1,2,1]', '6'),
('Binary Search', 'EASY', 'Given an array of integers nums which is sorted in ascending order, and an integer target, write a function to search target in nums.', 'Array,Binary Search', 'nums = [-1,0,3,5,9,12], target = 9', '4'),
('Climbing Stairs', 'EASY', 'You are climbing a staircase. It takes n steps to reach the top. Each time you can either climb 1 or 2 steps. In how many distinct ways can you climb to the top?', 'Math,Dynamic Programming', 'n = 3', '3'),
('Container With Most Water', 'MEDIUM', 'Given n non-negative integers representing heights, find two lines that together with x-axis forms container with most water.', 'Array,Two Pointers', 'height = [1,8,6,2,5,4,8,3,7]', '49'),
('Product of Array Except Self', 'MEDIUM', 'Given an array nums, return an array output such that output[i] equals product of all elements except nums[i].', 'Array,Prefix Sum', 'nums = [1,2,3,4]', '[24,12,8,6]'),
('Find Missing Number', 'EASY', 'Given an array containing n distinct numbers from 0 to n, find the missing number.', 'Array,Math,Bit Manipulation', 'nums = [3,0,1]', '2'),
('Rotate Array', 'MEDIUM', 'Given an array, rotate the array to the right by k steps.', 'Array,Two Pointers', 'nums = [1,2,3,4,5,6,7], k = 3', '[5,6,7,1,2,3,4]'),
('Best Time to Buy and Sell Stock', 'EASY', 'Find maximum profit from buying and selling stock once.', 'Array,Dynamic Programming', 'prices = [7,1,5,3,6,4]', '5'),
('Merge Intervals', 'MEDIUM', 'Given collection of intervals, merge all overlapping intervals.', 'Array,Sorting', 'intervals = [[1,3],[2,6],[8,10],[15,18]]', '[[1,6],[8,10],[15,18]]'),
('Next Permutation', 'MEDIUM', 'Find lexicographically next greater permutation of numbers.', 'Array,Two Pointers', 'nums = [1,2,3]', '[1,3,2]'),
('3Sum', 'MEDIUM', 'Find all unique triplets that sum to zero.', 'Array,Two Pointers,Sorting', 'nums = [-1,0,1,2,-1,-4]', '[[-1,-1,2],[-1,0,1]]'),
('Remove Duplicates from Sorted Array', 'EASY', 'Remove duplicates in-place from sorted array.', 'Array,Two Pointers', 'nums = [1,1,2]', '2'),
('Search in Rotated Sorted Array', 'MEDIUM', 'Search target in rotated sorted array.', 'Array,Binary Search', 'nums = [4,5,6,7,0,1,2], target = 0', '4'),
('Longest Substring Without Repeating Characters', 'MEDIUM', 'Find length of longest substring without repeating characters.', 'String,Sliding Window,Hash Table', 's = "abcabcbb"', '3'),
('Group Anagrams', 'MEDIUM', 'Group strings that are anagrams of each other.', 'String,Hash Table,Sorting', 'strs = ["eat","tea","tan","ate","nat","bat"]', '[["bat"],["nat","tan"],["ate","eat","tea"]]'),
('Valid Anagram', 'EASY', 'Check if two strings are anagrams.', 'String,Hash Table,Sorting', 's = "anagram", t = "nagaram"', 'true'),
('Palindrome Check', 'EASY', 'Check if a string is a palindrome, considering only alphanumeric characters.', 'String,Two Pointers', 's = "A man, a plan, a canal: Panama"', 'true'),
('String to Integer (atoi)', 'MEDIUM', 'Convert string to 32-bit signed integer.', 'String,Math', 's = "42"', '42'),
('Longest Common Prefix', 'EASY', 'Find longest common prefix string among array of strings.', 'String', 'strs = ["flower","flow","flight"]', '"fl"'),
('Word Break', 'MEDIUM', 'Check if string can be segmented into dictionary words.', 'String,Dynamic Programming,Hash Table', 's = "leetcode", wordDict = ["leet","code"]', 'true'),
('Minimum Window Substring', 'HARD', 'Find minimum window in s which contains all characters of t.', 'String,Sliding Window,Hash Table', 's = "ADOBECODEBANC", t = "ABC"', '"BANC"'),
('Edit Distance', 'HARD', 'Find minimum operations to convert word1 to word2.', 'String,Dynamic Programming', 'word1 = "horse", word2 = "ros"', '3'),
('Regular Expression Matching', 'HARD', 'Implement regular expression matching with . and *.', 'String,Dynamic Programming,Recursion', 's = "aa", p = "a*"', 'true'),
('Add Two Numbers', 'MEDIUM', 'Add two numbers represented as linked lists.', 'Linked List,Math,Recursion', 'l1 = [2,4,3], l2 = [5,6,4]', '[7,0,8]'),
('Remove Nth Node From End', 'MEDIUM', 'Remove nth node from end of linked list.', 'Linked List,Two Pointers', 'head = [1,2,3,4,5], n = 2', '[1,2,3,5]'),
('Merge Two Sorted Lists', 'EASY', 'Merge two sorted linked lists.', 'Linked List,Recursion', 'list1 = [1,2,4], list2 = [1,3,4]', '[1,1,2,3,4,4]'),
('Linked List Cycle', 'EASY', 'Detect if linked list has cycle.', 'Linked List,Hash Table,Two Pointers', 'head = [3,2,0,-4], pos = 1', 'true'),
('Copy List with Random Pointer', 'MEDIUM', 'Deep copy linked list with random pointers.', 'Linked List,Hash Table', 'head = [[7,null],[13,0],[11,4],[10,2],[1,0]]', '[[7,null],[13,0],[11,4],[10,2],[1,0]]'),
('Maximum Depth of Binary Tree', 'EASY', 'Find maximum depth of binary tree.', 'Tree,DFS,BFS,Binary Tree', 'root = [3,9,20,null,null,15,7]', '3'),
('Same Tree', 'EASY', 'Check if two binary trees are same.', 'Tree,DFS,BFS,Binary Tree', 'p = [1,2,3], q = [1,2,3]', 'true'),
('Invert Binary Tree', 'EASY', 'Invert/mirror a binary tree.', 'Tree,DFS,BFS,Binary Tree', 'root = [4,2,7,1,3,6,9]', '[4,7,2,9,6,3,1]'),
('Binary Tree Level Order Traversal', 'MEDIUM', 'Return level order traversal of binary tree.', 'Tree,BFS,Binary Tree', 'root = [3,9,20,null,null,15,7]', '[[3],[9,20],[15,7]]'),
('Symmetric Tree', 'EASY', 'Check if binary tree is symmetric.', 'Tree,DFS,BFS,Binary Tree', 'root = [1,2,2,3,4,4,3]', 'true'),
('Path Sum', 'EASY', 'Check if tree has root-to-leaf path with given sum.', 'Tree,DFS,Binary Tree', 'root = [5,4,8,11,null,13,4,7,2,null,null,null,1], targetSum = 22', 'true'),
('Construct Binary Tree from Preorder and Inorder', 'MEDIUM', 'Build tree from preorder and inorder traversals.', 'Tree,Array,Hash Table,Divide and Conquer,Binary Tree', 'preorder = [3,9,20,15,7], inorder = [9,3,15,20,7]', '[3,9,20,null,null,15,7]'),
('Binary Tree Maximum Path Sum', 'HARD', 'Find maximum path sum in binary tree.', 'Tree,DFS,Dynamic Programming,Binary Tree', 'root = [1,2,3]', '6'),
('Serialize and Deserialize Binary Tree', 'HARD', 'Serialize and deserialize binary tree.', 'Tree,DFS,BFS,Design,String,Binary Tree', 'root = [1,2,3,null,null,4,5]', '"1,2,3,null,null,4,5"'),
('Lowest Common Ancestor of Binary Tree', 'MEDIUM', 'Find lowest common ancestor of two nodes.', 'Tree,DFS,Binary Tree', 'root = [3,5,1,6,2,0,8,null,null,7,4], p = 5, q = 1', '3'),
('Number of Islands', 'MEDIUM', 'Count number of islands in 2D grid.', 'Array,DFS,BFS,Union Find,Matrix', 'grid = [["1","1","1","1","0"],["1","1","0","1","0"],["1","1","0","0","0"],["0","0","0","0","0"]]', '1'),
('Clone Graph', 'MEDIUM', 'Deep clone undirected graph.', 'Hash Table,DFS,BFS,Graph', 'adjList = [[2,4],[1,3],[2,4],[1,3]]', '[[2,4],[1,3],[2,4],[1,3]]'),
('Course Schedule', 'MEDIUM', 'Check if all courses can be finished (topological sort).', 'DFS,BFS,Graph,Topological Sort', 'numCourses = 2, prerequisites = [[1,0]]', 'true'),
('Pacific Atlantic Water Flow', 'MEDIUM', 'Find cells where rain can flow to both oceans.', 'Array,DFS,BFS,Matrix', 'heights = [[1,2,2,3,5],[3,2,3,4,4],[2,4,5,3,1],[6,7,1,4,5],[5,1,1,2,4]]', '[[0,4],[1,3],[1,4],[2,2],[3,0],[3,1],[4,0]]'),
('Word Ladder', 'HARD', 'Find shortest transformation sequence from beginWord to endWord.', 'Hash Table,String,BFS', 'beginWord = "hit", endWord = "cog", wordList = ["hot","dot","dog","lot","log","cog"]', '5'),
('House Robber', 'MEDIUM', 'Rob houses to get maximum money without robbing adjacent houses.', 'Array,Dynamic Programming', 'nums = [1,2,3,1]', '4'),
('Coin Change', 'MEDIUM', 'Find minimum coins needed to make amount.', 'Array,Dynamic Programming,BFS', 'coins = [1,3,4], amount = 6', '2'),
('Longest Increasing Subsequence', 'MEDIUM', 'Find length of longest increasing subsequence.', 'Array,Binary Search,Dynamic Programming', 'nums = [10,9,2,5,3,7,101,18]', '4'),
('Word Break II', 'HARD', 'Return all possible word break combinations.', 'Array,Hash Table,String,Dynamic Programming,Backtracking,Trie,Memoization', 's = "catsanddog", wordDict = ["cat","cats","and","sand","dog"]', '["cats and dog","cat sand dog"]'),
('Jump Game', 'MEDIUM', 'Check if you can reach last index.', 'Array,Dynamic Programming,Greedy', 'nums = [2,3,1,1,4]', 'true'),
('Unique Paths', 'MEDIUM', 'Count unique paths in grid from top-left to bottom-right.', 'Math,Dynamic Programming,Combinatorics', 'm = 3, n = 7', '28'),
('Decode Ways', 'MEDIUM', 'Count ways to decode numeric string to letters.', 'String,Dynamic Programming', 's = "12"', '2'),
('Minimum Path Sum', 'MEDIUM', 'Find minimum path sum from top-left to bottom-right.', 'Array,Dynamic Programming,Matrix', 'grid = [[1,3,1],[1,5,1],[4,2,1]]', '7'),
('Palindromic Substrings', 'MEDIUM', 'Count palindromic substrings.', 'String,Dynamic Programming', 's = "abc"', '3'),
('Longest Common Subsequence', 'MEDIUM', 'Find length of longest common subsequence.', 'String,Dynamic Programming', 'text1 = "abcde", text2 = "ace"', '3'),
('Implement Stack using Queues', 'EASY', 'Implement stack using only queue operations.', 'Stack,Design,Queue', 'MyStack stack = new MyStack();', 'push/pop/top/empty operations'),
('Daily Temperatures', 'MEDIUM', 'Find days until warmer temperature for each day.', 'Array,Stack,Monotonic Stack', 'temperatures = [73,74,75,71,69,72,76,73]', '[1,1,4,2,1,1,0,0]'),
('Largest Rectangle in Histogram', 'HARD', 'Find area of largest rectangle in histogram.', 'Array,Stack,Monotonic Stack', 'heights = [2,1,5,6,2,3]', '10'),
('Sliding Window Maximum', 'HARD', 'Find maximum element in each sliding window.', 'Array,Queue,Sliding Window,Heap,Monotonic Queue', 'nums = [1,3,-1,-3,5,3,6,7], k = 3', '[3,3,5,5,6,7]'),
('Min Stack', 'EASY', 'Design stack supporting push, pop, top, and getMin in O(1).', 'Stack,Design', 'MinStack minStack = new MinStack();', 'push/pop/top/getMin operations'),
('Generate Parentheses', 'MEDIUM', 'Generate all valid parentheses combinations.', 'String,Dynamic Programming,Backtracking', 'n = 3', '["((()))","(()())","(())()","()(())","()()()"]'),
('Permutations', 'MEDIUM', 'Generate all permutations of array.', 'Array,Backtracking', 'nums = [1,2,3]', '[[1,2,3],[1,3,2],[2,1,3],[2,3,1],[3,1,2],[3,2,1]]'),
('Subsets', 'MEDIUM', 'Generate all possible subsets.', 'Array,Backtracking,Bit Manipulation', 'nums = [1,2,3]', '[[],[1],[2],[1,2],[3],[1,3],[2,3],[1,2,3]]'),
('N-Queens', 'HARD', 'Place n queens on n×n chessboard.', 'Array,Backtracking', 'n = 4', '[[\".Q..\",\"...Q\",\"Q...\",\"..Q.\"],[\"..Q.\",\"Q...\",\"...Q\",\".Q..\"]]'),
('Combination Sum', 'MEDIUM', 'Find combinations that sum to target.', 'Array,Backtracking', 'candidates = [2,3,6,7], target = 7', '[[2,2,3],[7]]'),
('Median of Two Sorted Arrays', 'HARD', 'Find median of two sorted arrays.', 'Array,Binary Search,Divide and Conquer', 'nums1 = [1,3], nums2 = [2]', '2.0'),
('Wildcard Matching', 'HARD', 'Match string with wildcard pattern (* and ?).', 'String,Dynamic Programming,Greedy,Recursion', 's = "aa", p = "*"', 'true'),
('First Missing Positive', 'HARD', 'Find smallest missing positive integer.', 'Array,Hash Table', 'nums = [1,2,0]', '3'),
('Longest Valid Parentheses', 'HARD', 'Find length of longest valid parentheses substring.', 'String,Dynamic Programming,Stack', 's = ")()())"', '4'),
('Basic Calculator', 'HARD', 'Implement basic calculator with +, -, (, ).', 'Math,String,Stack,Recursion', 's = "1 + 1"', '2');

-- Insert sample users
INSERT INTO users (name, email, password, problems_solved, accuracy, total_submissions) VALUES
('Alice Johnson', 'alice@example.com', 'password123', 25, 85.5, 30),
('Bob Smith', 'bob@example.com', 'password123', 18, 78.2, 23),
('Carol Davis', 'carol@example.com', 'password123', 32, 91.3, 35),
('David Wilson', 'david@example.com', 'password123', 15, 73.8, 20),
('Eva Brown', 'eva@example.com', 'password123', 28, 88.9, 32);

INSERT INTO problem_solutions (problem_id, name, logic, time_complexity, space_complexity, example) VALUES
-- Two Sum (id=1)
(1, 'Brute Force',
 'Check all pairs (i,j). If nums[i]+nums[j]==target, return indices.',
 'O(n^2)', 'O(1)',
 'nums=[2,7,11,15], target=9 → [0,1]'),

(1, 'HashMap',
 'Store nums[i] → index in map. For each element, check if target-nums[i] in map.',
 'O(n)', 'O(n)',
 'nums=[2,7,11,15], target=9 → [0,1]'),

(1, 'Sorting + Two Pointers',
 'Sort array with original indices. Move left/right pointers inward until sum==target.',
 'O(n log n)', 'O(1)',
 'nums=[2,7,11,15], target=9 → [0,1]'),


-- Reverse Linked List (id=2)
(2, 'Brute Force',
 'Traverse the list, store values in an array, then build a new reversed list from array.',
 'O(n)', 'O(n)',
 'head = [1,2,3,4,5] → array = [1,2,3,4,5] → reversed = [5,4,3,2,1]'),

(2, 'Iterative Pointers',
 'Use three pointers prev, curr, next. For each node: save next, reverse pointer, move prev and curr.',
 'O(n)', 'O(1)',
 '[1→2→3→4→5] → reversed → [5→4→3→2→1]'),

(2, 'Recursive',
 'Base: if head=null or single node return head. Recursively reverse rest and fix pointers.',
 'O(n)', 'O(n) recursion stack',
 '[1,2,3,4,5] → recursion attaches → [5,4,3,2,1]'),


-- Binary Tree Inorder Traversal (id=3)
(3, 'Recursive DFS',
 'Use recursion: visit left, then root, then right.',
 'O(n)', 'O(n) recursion stack',
 'Input: [1,null,2,3] → Output: [1,3,2]'),

(3, 'Iterative with Stack',
 'Use stack to simulate recursion. Push left nodes, process node, go right.',
 'O(n)', 'O(n)',
 'Input: [1,null,2,3] → Output: [1,3,2]'),

(3, 'Morris Traversal',
 'Modify tree temporarily to avoid recursion/stack, restore after traversal.',
 'O(n)', 'O(1)',
 'Input: [1,null,2,3] → Output: [1,3,2]'),


-- Maximum Subarray (id=4)
(4, 'Brute Force',
 'Check all subarrays, compute sums, keep max.',
 'O(n^2)', 'O(1)',
 'nums = [-2,1,-3,4,-1,2,1,-5,4] → max=6'),

(4, 'Prefix Sum',
 'Compute prefix sums and track min prefix seen so far. Max subarray = currPrefix - minPrefix.',
 'O(n)', 'O(1)',
 'nums = [-2,1,-3,4,-1,2,1,-5,4] → max=6'),

(4, 'Kadane’s Algorithm',
 'Iterate: currMax = max(nums[i], currMax+nums[i]); update globalMax.',
 'O(n)', 'O(1)',
 'nums = [-2,1,-3,4,-1,2,1,-5,4] → max=6'),


-- Merge k Sorted Lists (id=5)
(5, 'Brute Force',
 'Collect all nodes into an array, sort, rebuild list.',
 'O(N log N)', 'O(N)',
 'lists=[[1,4,5],[1,3,4],[2,6]] → [1,1,2,3,4,4,5,6]'),

(5, 'Pairwise Merge',
 'Merge lists one by one using two-list merge.',
 'O(kN)', 'O(1)',
 'lists=[[1,4,5],[1,3,4],[2,6]] → [1,1,2,3,4,4,5,6]'),

(5, 'Heap',
 'Push heads of lists into min-heap. Pop smallest, push its next, repeat.',
 'O(N log k)', 'O(k)',
 'lists=[[1,4,5],[1,3,4],[2,6]] → [1,1,2,3,4,4,5,6]'),


-- Valid Parentheses (id=6)
(6, 'Brute Force Replace',
 'Repeatedly remove () {} [] until string stops changing. If empty, valid.',
 'O(n^2)', 'O(n)',
 's="()[]{}" → becomes empty → valid'),

(6, 'Stack',
 'Push open brackets, pop on close if matches. Fail if mismatch.',
 'O(n)', 'O(n)',
 's="()[]{}" → stack empty at end → true'),

(6, 'Optimized Stack with HashMap',
 'Use hashmap for pairs, same logic as stack but cleaner and faster.',
 'O(n)', 'O(n)',
 's="()[]{}" → true'),


-- Longest Palindromic Substring (id=7)
(7, 'Brute Force',
 'Check all substrings, test palindrome.',
 'O(n^3)', 'O(1)',
 's="babad" → "bab"'),

(7, 'Expand Around Center',
 'Expand from each index (odd/even centers). Track longest.',
 'O(n^2)', 'O(1)',
 's="babad" → "bab" or "aba"'),

(7, 'Dynamic Programming',
 'dp[i][j] true if s[i]==s[j] and inside substring is palindrome.',
 'O(n^2)', 'O(n^2)',
 's="babad" → "bab"'),


-- Trapping Rain Water (id=8)
(8, 'Brute Force',
 'For each bar, water = min(maxLeft, maxRight) - height[i].',
 'O(n^2)', 'O(1)',
 'height=[0,1,0,2,1,0,1,3,2,1,2,1] → 6'),

(8, 'DP Precompute',
 'Precompute maxLeft and maxRight arrays, then compute water for each bar.',
 'O(n)', 'O(n)',
 'height=[...] → 6'),

(8, 'Two Pointers',
 'Keep left, right, leftMax, rightMax. Move smaller side inward.',
 'O(n)', 'O(1)',
 'height=[...] → 6'),


-- Binary Search (id=9)
(9, 'Brute Force',
 'Linear scan for target.',
 'O(n)', 'O(1)',
 'nums=[-1,0,3,5,9,12], target=9 → index=4'),

(9, 'Recursive Binary Search',
 'Divide range recursively until found or empty.',
 'O(log n)', 'O(log n) recursion',
 'target=9 → found at 4'),

(9, 'Iterative Binary Search',
 'Loop with left, right, mid. Adjust bounds until found.',
 'O(log n)', 'O(1)',
 'target=9 → found at 4'),


-- Climbing Stairs (id=10)
(10, 'Brute Force Recursion',
 'Try all paths: climb 1 or 2 at each step.',
 'O(2^n)', 'O(n)',
 'n=3 → ways=3'),

(10, 'DP Array',
 'dp[i]=dp[i-1]+dp[i-2]. Build bottom-up.',
 'O(n)', 'O(n)',
 'n=3 → ways=3'),

(10, 'Optimized Fibonacci',
 'Keep only last two values. Iteratively compute.',
 'O(n)', 'O(1)',
 'n=3 → ways=3'),
 
-- Container With Most Water (id=11)
(11, 'Brute Force', 'Check all pairs of lines, calculate area = min(height[i], height[j]) * (j-i), keep maximum area.', 'O(n^2)', 'O(1)', 'height=[1,8,6,2,5,4,8,3,7] → Check all pairs → max area = 49'),
(11, 'Improved', 'Use two pointers from ends, always move the pointer with smaller height inward to potentially find larger area.', 'O(n)', 'O(1)', 'height=[1,8,6,2,5,4,8,3,7] → Two pointers: left=0,right=8 → area = 49'),
(11, 'Optimized', 'Two pointers with early termination when current area cannot be improved further.', 'O(n)', 'O(1)', 'height=[1,8,6,2,5,4,8,3,7] → Optimized two pointers → area = 49'),

-- Product of Array Except Self (id=12)
(12, 'Brute Force', 'For each index i, multiply all other elements by nested loops, handle zeros separately.', 'O(n^2)', 'O(1)', 'nums=[1,2,3,4] → For each i, multiply all j≠i → [24,12,8,6]'),
(12, 'Improved', 'Calculate total product, then divide by current element for each position, handle zeros with counter.', 'O(n)', 'O(1)', 'nums=[1,2,3,4] → product=24 → [24/1,24/2,24/3,24/4] = [24,12,8,6]'),
(12, 'Optimized', 'Two passes: left products, then right products on the fly using single output array.', 'O(n)', 'O(1)', 'nums=[1,2,3,4] → Left pass, then right pass → [24,12,8,6]'),

-- Find Missing Number (id=13)
(13, 'Brute Force', 'For each number from 0 to n, check if it exists in array using linear search.', 'O(n^2)', 'O(1)', 'nums=[3,0,1] → Check 0,1,2,3 in array → 2 is missing'),
(13, 'Improved', 'Use hash set to store all numbers, then check which number from 0 to n is missing.', 'O(n)', 'O(n)', 'nums=[3,0,1] → set={0,1,3} → 2 not in set'),
(13, 'Optimized', 'Use sum formula: expected sum - actual sum = missing number, or use XOR properties.', 'O(n)', 'O(1)', 'nums=[3,0,1] → sum(0,1,2,3)=6, sum(nums)=4 → 6-4=2'),

-- Rotate Array (id=14)
(14, 'Brute Force', 'Rotate one position at a time, k times. Each rotation moves all elements one position right.', 'O(n*k)', 'O(1)', 'nums=[1,2,3,4,5,6,7], k=3 → Rotate 3 times → [5,6,7,1,2,3,4]'),
(14, 'Improved', 'Use extra array to place each element at its final rotated position directly.', 'O(n)', 'O(n)', 'nums=[1,2,3,4,5,6,7], k=3 → Copy to new array → [5,6,7,1,2,3,4]'),
(14, 'Optimized', 'Reverse entire array, then reverse first k elements, then reverse remaining elements.', 'O(n)', 'O(1)', 'nums=[1,2,3,4,5,6,7], k=3 → Reverse all, reverse[0:2], reverse[3:6] → [5,6,7,1,2,3,4]'),

-- Best Time to Buy and Sell Stock (id=15)
(15, 'Brute Force', 'Check all pairs (buy_day, sell_day) where buy_day < sell_day, keep maximum profit.', 'O(n^2)', 'O(1)', 'prices=[7,1,5,3,6,4] → Check all pairs → max profit = 5 (buy at 1, sell at 6)'),
(15, 'Improved', 'Track minimum price seen so far and maximum profit, update both in single pass.', 'O(n)', 'O(1)', 'prices=[7,1,5,3,6,4] → Track min=1, max_profit=5'),
(15, 'Optimized', 'Single pass with early termination if current price is lower than all previous prices.', 'O(n)', 'O(1)', 'prices=[7,1,5,3,6,4] → Optimized single pass → profit = 5'),

-- Merge Intervals (id=16)
(16, 'Brute Force', 'Compare each interval with every other interval, merge if overlapping, repeat until no more merges.', 'O(n^2)', 'O(n)', 'intervals=[[1,3],[2,6],[8,10]] → Multiple passes to merge overlaps'),
(16, 'Improved', 'Sort intervals by start time, then merge overlapping intervals in one pass.', 'O(n log n)', 'O(1)', 'intervals=[[1,3],[2,6],[8,10]] → Sort, then merge → [[1,6],[8,10]]'),
(16, 'Optimized', 'Sort intervals and merge in-place to minimize space usage and optimize for memory.', 'O(n log n)', 'O(1)', 'intervals=[[1,3],[2,6],[8,10]] → Sort and in-place merge → [[1,6],[8,10]]'),

-- Next Permutation (id=17)
(17, 'Brute Force', 'Generate all permutations, sort them, find current permutation and return next one.', 'O(n!)', 'O(n!)', 'nums=[1,2,3] → Generate all perms → Find [1,2,3] → Return [1,3,2]'),
(17, 'Improved', 'Find rightmost ascending pair, swap with smallest larger element to right, sort suffix.', 'O(n log n)', 'O(1)', 'nums=[1,2,3] → Find pair (2,3), swap 2 with next larger, sort suffix'),
(17, 'Optimized', 'Find rightmost ascending pair, swap with next larger element, reverse suffix instead of sorting.', 'O(n)', 'O(1)', 'nums=[1,2,3] → Find pair, swap, reverse suffix → [1,3,2]'),

-- 3Sum (id=18)
(18, 'Brute Force', 'Check all triplets (i,j,k) with three nested loops, add to result if sum equals zero.', 'O(n^3)', 'O(1)', 'nums=[-1,0,1,2,-1,-4] → Check all triplets → [[-1,-1,2],[-1,0,1]]'),
(18, 'Improved', 'Sort array, fix first element, use hash set for remaining two elements to achieve sum of zero.', 'O(n^2)', 'O(n)', 'nums=[-1,0,1,2,-1,-4] → Sort, fix first, hash lookup for pair'),
(18, 'Optimized', 'Sort array, fix first element, use two pointers for remaining elements to find zero sum.', 'O(n^2)', 'O(1)', 'nums=[-1,0,1,2,-1,-4] → Sort, fix first, two pointers → [[-1,-1,2],[-1,0,1]]'),

-- Remove Duplicates from Sorted Array (id=19)
(19, 'Brute Force', 'Create new array, copy unique elements by comparing with previous element.', 'O(n)', 'O(n)', 'nums=[1,1,2] → New array [1,2] → length = 2'),
(19, 'Improved', 'Use two pointers: slow for unique position, fast for scanning, overwrite duplicates.', 'O(n)', 'O(1)', 'nums=[1,1,2] → Two pointers in-place → length = 2'),
(19, 'Optimized', 'Single pointer with early termination when no more unique elements possible.', 'O(n)', 'O(1)', 'nums=[1,1,2] → Optimized single pass → length = 2'),

-- Search in Rotated Sorted Array (id=20)
(20, 'Brute Force', 'Linear scan through entire array to find target element.', 'O(n)', 'O(1)', 'nums=[4,5,6,7,0,1,2], target=0 → Linear scan → index = 4'),
(20, 'Improved', 'Find rotation point first, then apply binary search on appropriate half.', 'O(log n)', 'O(1)', 'nums=[4,5,6,7,0,1,2], target=0 → Find pivot, then binary search'),
(20, 'Optimized', 'Modified binary search: determine which half is sorted, then decide which half to search.', 'O(log n)', 'O(1)', 'nums=[4,5,6,7,0,1,2], target=0 → Modified binary search → index = 4'),

-- Longest Substring Without Repeating Characters (id=21)
(21, 'Brute Force', 'Check all substrings, for each substring verify if all characters are unique.', 'O(n^3)', 'O(min(m,n))', 's="abcabcbb" → Check all substrings → length = 3'),
(21, 'Improved', 'Use sliding window with hash set, expand window while unique, shrink when duplicate found.', 'O(n)', 'O(min(m,n))', 's="abcabcbb" → Sliding window with set → length = 3'),
(21, 'Optimized', 'Sliding window with hash map storing indices, jump directly past duplicate character.', 'O(n)', 'O(min(m,n))', 's="abcabcbb" → Optimized sliding window → length = 3'),

-- Group Anagrams (id=22)
(22, 'Brute Force', 'For each string, check against all other strings if they are anagrams by sorting both.', 'O(n^2 * k log k)', 'O(n*k)', 'strs=["eat","tea","tan"] → Compare all pairs → [["eat","tea"],["tan"]]'),
(22, 'Improved', 'Sort each string and use sorted version as key in hash map to group anagrams.', 'O(n*k log k)', 'O(n*k)', 'strs=["eat","tea","tan"] → Sort as keys → [["eat","tea"],["tan"]]'),
(22, 'Optimized', 'Use character frequency count as hash key instead of sorting for better performance.', 'O(n*k)', 'O(n*k)', 'strs=["eat","tea","tan"] → Char count as key → [["eat","tea"],["tan"]]'),

-- Valid Anagram (id=23)
(23, 'Brute Force', 'Sort both strings and compare if they are equal after sorting.', 'O(n log n)', 'O(1)', 's="anagram", t="nagaram" → Sort both → "aaagmnr" == "aaagmnr" → true'),
(23, 'Improved', 'Count frequency of each character in both strings, compare frequency arrays.', 'O(n)', 'O(1)', 's="anagram", t="nagaram" → Count chars → frequencies match → true'),
(23, 'Optimized', 'Use single frequency array, increment for first string, decrement for second string.', 'O(n)', 'O(1)', 's="anagram", t="nagaram" → Single pass counting → all counts zero → true'),

-- Palindrome Check (id=24)
(24, 'Brute Force', 'Clean string by removing non-alphanumeric, reverse it and compare with original.', 'O(n)', 'O(n)', 's="A man, a plan, a canal: Panama" → Clean, reverse, compare → true'),
(24, 'Improved', 'Use two pointers from both ends, skip non-alphanumeric characters, compare characters.', 'O(n)', 'O(1)', 's="A man, a plan, a canal: Panama" → Two pointers, skip invalid → true'),
(24, 'Optimized', 'Two pointers with case-insensitive comparison and efficient character validation.', 'O(n)', 'O(1)', 's="A man, a plan, a canal: Panama" → Optimized two pointers → true'),

-- String to Integer (atoi) (id=25)
(25, 'Brute Force', 'Process character by character with multiple passes for validation and conversion.', 'O(n)', 'O(n)', 's="42" → Multiple passes → 42'),
(25, 'Improved', 'Single pass processing: handle whitespace, sign, digits with overflow detection.', 'O(n)', 'O(1)', 's="42" → Single pass with state machine → 42'),
(25, 'Optimized', 'Optimized single pass with early termination and efficient overflow checking.', 'O(n)', 'O(1)', 's="42" → Optimized parsing → 42'),

-- Longest Common Prefix (id=26)
(26, 'Brute Force', 'Compare each string with every other string character by character to find common prefix.', 'O(S * n)', 'O(1)', 'strs=["flower","flow","flight"] → Compare all pairs → "fl"'),
(26, 'Improved', 'Use first string as reference, compare with all other strings character by character.', 'O(S)', 'O(1)', 'strs=["flower","flow","flight"] → Compare with first → "fl"'),
(26, 'Optimized', 'Binary search on prefix length or divide and conquer approach for better performance.', 'O(S * log n)', 'O(1)', 'strs=["flower","flow","flight"] → Binary search on length → "fl"'),

-- Word Break (id=27)
(27, 'Brute Force', 'Try all possible ways to break the string recursively, check if each part is in dictionary.', 'O(2^n)', 'O(n)', 's="leetcode", dict=["leet","code"] → Try all breaks recursively → true'),
(27, 'Improved', 'Use memoization with recursion to avoid recomputing same subproblems.', 'O(n^2)', 'O(n)', 's="leetcode", dict=["leet","code"] → Memoized recursion → true'),
(27, 'Optimized', 'Bottom-up dynamic programming: dp[i] = true if s[0:i] can be segmented.', 'O(n^2)', 'O(n)', 's="leetcode", dict=["leet","code"] → DP array → true'),

-- Minimum Window Substring (id=28)
(28, 'Brute Force', 'Check all possible substrings, for each check if it contains all characters of t.', 'O(n^3)', 'O(k)', 's="ADOBECODEBANC", t="ABC" → Check all substrings → "BANC"'),
(28, 'Improved', 'Use sliding window: expand until valid window found, then contract while maintaining validity.', 'O(n)', 'O(k)', 's="ADOBECODEBANC", t="ABC" → Sliding window → "BANC"'),
(28, 'Optimized', 'Optimized sliding window with character frequency maps for efficient window validation.', 'O(n)', 'O(k)', 's="ADOBECODEBANC", t="ABC" → Optimized sliding window → "BANC"'),

-- Edit Distance (id=29)
(29, 'Brute Force', 'Try all possible operations recursively: insert, delete, replace at each position.', 'O(3^max(m,n))', 'O(max(m,n))', 'word1="horse", word2="ros" → Try all operations → 3'),
(29, 'Improved', 'Use memoization with recursion to cache results of subproblems.', 'O(m*n)', 'O(m*n)', 'word1="horse", word2="ros" → Memoized recursion → 3'),
(29, 'Optimized', 'Bottom-up DP with space optimization using only two rows instead of full matrix.', 'O(m*n)', 'O(min(m,n))', 'word1="horse", word2="ros" → Space-optimized DP → 3'),

-- Regular Expression Matching (id=30)
(30, 'Brute Force', 'Try all possible ways to match pattern recursively without any optimization.', 'O(2^(m+n))', 'O(m+n)', 's="aa", p="a*" → Recursive matching → true'),
(30, 'Improved', 'Use memoization to cache results of matching subproblems.', 'O(m*n)', 'O(m*n)', 's="aa", p="a*" → Memoized recursion → true'),
(30, 'Optimized', 'Bottom-up dynamic programming with optimized space using rolling arrays.', 'O(m*n)', 'O(n)', 's="aa", p="a*" → Space-optimized DP → true'),

-- Add Two Numbers (id=31)
(31, 'Brute Force', 'Convert linked lists to integers, add them, convert result back to linked list.', 'O(max(m,n))', 'O(max(m,n))', 'l1=[2,4,3], l2=[5,6,4] → Convert to int, add, convert back → [7,0,8]'),
(31, 'Improved', 'Traverse both lists simultaneously, add corresponding digits with carry handling.', 'O(max(m,n))', 'O(max(m,n))', 'l1=[2,4,3], l2=[5,6,4] → Simultaneous traversal → [7,0,8]'),
(31, 'Optimized', 'Single pass with optimized carry handling and edge case management.', 'O(max(m,n))', 'O(1)', 'l1=[2,4,3], l2=[5,6,4] → Optimized single pass → [7,0,8]'),

-- Remove Nth Node From End (id=32)
(32, 'Brute Force', 'Two pass: first pass to find length, second pass to remove (length-n+1)th node.', 'O(n)', 'O(1)', 'head=[1,2,3,4,5], n=2 → Two passes → [1,2,3,5]'),
(32, 'Improved', 'Use two pointers: fast pointer moves n steps ahead, then both move until fast reaches end.', 'O(n)', 'O(1)', 'head=[1,2,3,4,5], n=2 → Two pointers → [1,2,3,5]'),
(32, 'Optimized', 'Single pass two pointers with optimized edge case handling for removing head.', 'O(n)', 'O(1)', 'head=[1,2,3,4,5], n=2 → Optimized two pointers → [1,2,3,5]'),

-- Merge Two Sorted Lists (id=33)
(33, 'Brute Force', 'Collect all nodes in array, sort array, rebuild linked list from sorted array.', 'O(n log n)', 'O(n)', 'list1=[1,2,4], list2=[1,3,4] → Collect, sort, rebuild → [1,1,2,3,4,4]'),
(33, 'Improved', 'Use iterative approach with dummy head, compare heads and attach smaller one.', 'O(n)', 'O(1)', 'list1=[1,2,4], list2=[1,3,4] → Iterative merge → [1,1,2,3,4,4]'),
(33, 'Optimized', 'Recursive merge with tail call optimization for better space efficiency.', 'O(n)', 'O(n)', 'list1=[1,2,4], list2=[1,3,4] → Recursive merge → [1,1,2,3,4,4]'),

-- Linked List Cycle (id=34)
(34, 'Brute Force', 'Use hash set to store visited nodes, if we visit a node twice, cycle exists.', 'O(n)', 'O(n)', 'head=[3,2,0,-4], pos=1 → Hash set detects revisit → true'),
(34, 'Improved', 'Floyds cycle detection: use slow and fast pointers, if they meet, cycle exists.', 'O(n)', 'O(1)', 'head=[3,2,0,-4], pos=1 → Floyds algorithm → true'),
(34, 'Optimized', 'Optimized Floyds with early termination and efficient pointer movement.', 'O(n)', 'O(1)', 'head=[3,2,0,-4], pos=1 → Optimized Floyds → true'),

-- Copy List with Random Pointer (id=35)
(35, 'Brute Force', 'First pass: copy nodes and store in hash map. Second pass: set next and random pointers.', 'O(n)', 'O(n)', 'head=[[7,null],[13,0]] → Two passes with hash map → copied list'),
(35, 'Improved', 'Interweave original and copied nodes, set random pointers, then separate lists.', 'O(n)', 'O(1)', 'head=[[7,null],[13,0]] → Interweave approach → copied list'),
(35, 'Optimized', 'Single pass interweaving with optimized pointer manipulation for better performance.', 'O(n)', 'O(1)', 'head=[[7,null],[13,0]] → Optimized interweaving → copied list'),

-- Maximum Depth of Binary Tree (id=36)
(36, 'Brute Force', 'For each node, recursively calculate left and right subtree depths, return max + 1.', 'O(n)', 'O(n)', 'root=[3,9,20,null,null,15,7] → Recursive depth calculation → 3'),
(36, 'Improved', 'Use level-order traversal (BFS) with queue to count levels.', 'O(n)', 'O(w)', 'root=[3,9,20,null,null,15,7] → BFS level counting → 3'),
(36, 'Optimized', 'Iterative DFS with stack, avoiding recursion overhead for better space efficiency.', 'O(n)', 'O(h)', 'root=[3,9,20,null,null,15,7] → Iterative DFS → 3'),

-- Same Tree (id=37)
(37, 'Brute Force', 'Recursively compare each node: check value equality and recursively check left and right subtrees.', 'O(n)', 'O(n)', 'p=[1,2,3], q=[1,2,3] → Recursive comparison → true'),
(37, 'Improved', 'Use iterative approach with two stacks to avoid recursion overhead.', 'O(n)', 'O(n)', 'p=[1,2,3], q=[1,2,3] → Iterative with stacks → true'),
(37, 'Optimized', 'Early termination with optimized null checking and structure comparison.', 'O(n)', 'O(h)', 'p=[1,2,3], q=[1,2,3] → Optimized comparison → true'),

-- Invert Binary Tree (id=38)
(38, 'Brute Force', 'Recursively swap left and right children for each node in the tree.', 'O(n)', 'O(n)', 'root=[4,2,7,1,3,6,9] → Recursive swap → [4,7,2,9,6,3,1]'),
(38, 'Improved', 'Use iterative approach with queue (BFS) to swap children level by level.', 'O(n)', 'O(w)', 'root=[4,2,7,1,3,6,9] → BFS with queue → [4,7,2,9,6,3,1]'),
(38, 'Optimized', 'Iterative DFS with stack for better space efficiency in skewed trees.', 'O(n)', 'O(h)', 'root=[4,2,7,1,3,6,9] → Iterative DFS → [4,7,2,9,6,3,1]'),

-- Binary Tree Level Order Traversal (id=39)
(39, 'Brute Force', 'For each level from 0 to max depth, traverse tree and collect nodes at that level.', 'O(n * h)', 'O(n)', 'root=[3,9,20,null,null,15,7] → Multiple traversals → [[3],[9,20],[15,7]]'),
(39, 'Improved', 'Use BFS with queue, process nodes level by level using queue size.', 'O(n)', 'O(w)', 'root=[3,9,20,null,null,15,7] → BFS level processing → [[3],[9,20],[15,7]]'),
(39, 'Optimized', 'BFS with size tracking for efficient level separation without extra data structures.', 'O(n)', 'O(w)', 'root=[3,9,20,null,null,15,7] → Optimized BFS → [[3],[9,20],[15,7]]'),

-- Symmetric Tree (id=40)
(40, 'Brute Force', 'Create mirror of tree, then compare original with mirrored version for equality.', 'O(n)', 'O(n)', 'root=[1,2,2,3,4,4,3] → Create mirror, compare → true'),
(40, 'Improved', 'Recursively check if left subtree is mirror of right subtree without creating copy.', 'O(n)', 'O(h)', 'root=[1,2,2,3,4,4,3] → Recursive mirror check → true'),
(40, 'Optimized', 'Iterative approach with two queues/stacks for space-efficient mirror checking.', 'O(n)', 'O(w)', 'root=[1,2,2,3,4,4,3] → Iterative mirror check → true'),

-- Path Sum (id=41)
(41, 'Brute Force', 'For each leaf node, check if path from root has target sum using DFS.', 'O(n * h)', 'O(h)', 'root=[5,4,8,11,null,13,4,7,2,null,null,null,1], target=22 → Check all paths → true'),
(41, 'Improved', 'Single DFS traversal, subtract current node value from target, check if leaf reaches 0.', 'O(n)', 'O(h)', 'root=[...], target=22 → Single DFS with target reduction → true'),
(41, 'Optimized', 'Iterative DFS with stack storing node and remaining sum for better space management.', 'O(n)', 'O(h)', 'root=[...], target=22 → Iterative DFS with stack → true'),

-- Construct Binary Tree from Preorder and Inorder (id=42)
(42, 'Brute Force', 'For each node in preorder, find its position in inorder, recursively build left and right subtrees.', 'O(n^2)', 'O(n)', 'preorder=[3,9,20,15,7], inorder=[9,3,15,20,7] → Find positions, recurse → tree'),
(42, 'Improved', 'Use hash map to store inorder indices, reducing search time for each node position.', 'O(n)', 'O(n)', 'preorder=[3,9,20,15,7], inorder=[9,3,15,20,7] → Hash map lookup → tree'),
(42, 'Optimized', 'Optimized recursion with index tracking instead of array slicing for better performance.', 'O(n)', 'O(n)', 'preorder=[3,9,20,15,7], inorder=[9,3,15,20,7] → Index-based recursion → tree'),

-- Binary Tree Maximum Path Sum (id=43)
(43, 'Brute Force', 'For each node, consider all possible paths passing through it, calculate sums.', 'O(n^2)', 'O(h)', 'root=[1,2,3] → Check all paths through each node → max sum = 6'),
(43, 'Improved', 'Use recursion: for each node, calculate max path sum ending at that node.', 'O(n)', 'O(h)', 'root=[1,2,3] → Recursive max path calculation → 6'),
(43, 'Optimized', 'Single DFS pass with global maximum tracking, considering paths through current node.', 'O(n)', 'O(h)', 'root=[1,2,3] → Single DFS with global max → 6'),

-- Serialize and Deserialize Binary Tree (id=44)
(44, 'Brute Force', 'Use level-order traversal for serialization, reconstruct level by level for deserialization.', 'O(n)', 'O(n)', 'root=[1,2,3,null,null,4,5] → Level-order serialize/deserialize → "1,2,3,null,null,4,5"'),
(44, 'Improved', 'Use preorder traversal with null markers for more compact serialization.', 'O(n)', 'O(n)', 'root=[1,2,3,null,null,4,5] → Preorder serialize/deserialize → compact string'),
(44, 'Optimized', 'Optimized preorder with efficient string building and parsing for better performance.', 'O(n)', 'O(h)', 'root=[1,2,3,null,null,4,5] → Optimized preorder → efficient serialization'),

-- Lowest Common Ancestor of Binary Tree (id=45)
(45, 'Brute Force', 'Find paths from root to both nodes, compare paths to find last common node.', 'O(n)', 'O(n)', 'root=[3,5,1,6,2,0,8,null,null,7,4], p=5, q=1 → Find paths, compare → LCA = 3'),
(45, 'Improved', 'Use recursion: if current node is p or q, return it; else return non-null child result.', 'O(n)', 'O(h)', 'root=[...], p=5, q=1 → Recursive search → LCA = 3'),
(45, 'Optimized', 'Iterative approach with parent pointers stored in hash map for space efficiency.', 'O(n)', 'O(n)', 'root=[...], p=5, q=1 → Parent map approach → LCA = 3'),

-- Number of Islands (id=46)
(46, 'Brute Force', 'For each cell, if its land and unvisited, start BFS/DFS to mark entire island, increment count.', 'O(m*n)', 'O(m*n)', 'grid=[["1","1","0"],["1","0","0"]] → BFS/DFS for each island → count = 1'),
(46, 'Improved', 'Use DFS with visited array to avoid modifying original grid.', 'O(m*n)', 'O(m*n)', 'grid=[["1","1","0"],["1","0","0"]] → DFS with visited → count = 1'),
(46, 'Optimized', 'Modify grid in-place during DFS to mark visited cells, avoiding extra space.', 'O(m*n)', 'O(1)', 'grid=[["1","1","0"],["1","0","0"]] → In-place DFS → count = 1'),

-- Clone Graph (id=47)
(47, 'Brute Force', 'Use BFS/DFS to traverse original graph, create new nodes and edges using hash map.', 'O(V + E)', 'O(V)', 'adjList=[[2,4],[1,3],[2,4],[1,3]] → BFS/DFS clone → cloned graph'),
(47, 'Improved', 'Use DFS with hash map to clone nodes and edges in single traversal.', 'O(V + E)', 'O(V)', 'adjList=[[2,4],[1,3],[2,4],[1,3]] → DFS clone → cloned graph'),
(47, 'Optimized', 'Iterative DFS with stack to avoid recursion overhead in deep graphs.', 'O(V + E)', 'O(V)', 'adjList=[[2,4],[1,3],[2,4],[1,3]] → Iterative DFS clone → cloned graph'),

-- Course Schedule (id=48)
(48, 'Brute Force', 'Try all possible orderings of courses, check if any ordering satisfies all prerequisites.', 'O(n! * E)', 'O(n)', 'numCourses=2, prerequisites=[[1,0]] → Try orderings → valid order exists'),
(48, 'Improved', 'Use DFS with coloring (white/gray/black) to detect cycles in dependency graph.', 'O(V + E)', 'O(V)', 'numCourses=2, prerequisites=[[1,0]] → DFS cycle detection → true'),
(48, 'Optimized', 'Use Kahns algorithm (topological sort) with indegree counting for iterative solution.', 'O(V + E)', 'O(V)', 'numCourses=2, prerequisites=[[1,0]] → Kahns algorithm → true'),

-- Pacific Atlantic Water Flow (id=49)
(49, 'Brute Force', 'For each cell, use DFS/BFS to check if water can reach both Pacific and Atlantic oceans.', 'O((m*n)^2)', 'O(m*n)', 'heights=[[1,2,2,3,5],...] → Check each cell separately → result cells'),
(49, 'Improved', 'Use DFS from ocean borders inward, mark cells reachable by each ocean.', 'O(m*n)', 'O(m*n)', 'heights=[[1,2,2,3,5],...] → DFS from borders → intersection cells'),
(49, 'Optimized', 'Simultaneous DFS from both oceans with optimized visited tracking.', 'O(m*n)', 'O(m*n)', 'heights=[[1,2,2,3,5],...] → Optimized dual DFS → result cells'),

-- Word Ladder (id=50)
(50, 'Brute Force', 'Generate all possible one-character changes, recursively explore all paths to target.', 'O(n * 26^L)', 'O(n)', 'begin="hit", end="cog", wordList=[...] → Recursive exploration → length = 5'),
(50, 'Improved', 'Use BFS to find shortest transformation path, explore level by level.', 'O(n * L^2)', 'O(n)', 'begin="hit", end="cog", wordList=[...] → BFS shortest path → 5'),
(50, 'Optimized', 'Bidirectional BFS from both ends to reduce search space significantly.', 'O(n * L^2)', 'O(n)', 'begin="hit", end="cog", wordList=[...] → Bidirectional BFS → 5'),

-- House Robber (id=51)
(51, 'Brute Force', 'Try all possible combinations of houses to rob (2^n combinations), avoid adjacent houses.', 'O(2^n)', 'O(n)', 'nums=[1,2,3,1] → Try all combinations → max = 4'),
(51, 'Improved', 'Use recursion with memoization to avoid recalculating same subproblems.', 'O(n)', 'O(n)', 'nums=[1,2,3,1] → Memoized recursion → max = 4'),
(51, 'Optimized', 'Bottom-up DP with constant space, keeping only last two maximum values.', 'O(n)', 'O(1)', 'nums=[1,2,3,1] → Space-optimized DP → max = 4'),

-- Coin Change (id=52)
(52, 'Brute Force', 'Try all possible combinations of coins recursively, return minimum count.', 'O(S^n)', 'O(S)', 'coins=[1,3,4], amount=6 → Try all combinations → min = 2'),
(52, 'Improved', 'Use top-down DP with memoization to cache results of subproblems.', 'O(S * n)', 'O(S)', 'coins=[1,3,4], amount=6 → Memoized recursion → min = 2'),
(52, 'Optimized', 'Bottom-up DP with space optimization using rolling array technique.', 'O(S * n)', 'O(S)', 'coins=[1,3,4], amount=6 → Space-optimized DP → min = 2'),

-- Longest Increasing Subsequence (id=53)
(53, 'Brute Force', 'Generate all subsequences, check which ones are increasing, return maximum length.', 'O(2^n)', 'O(n)', 'nums=[10,9,2,5,3,7,101,18] → Check all subsequences → length = 4'),
(53, 'Improved', 'Use DP: dp[i] = length of LIS ending at index i, check all previous elements.', 'O(n^2)', 'O(n)', 'nums=[10,9,2,5,3,7,101,18] → DP approach → length = 4'),
(53, 'Optimized', 'Binary search with patience sorting: maintain array of smallest tail elements.', 'O(n log n)', 'O(n)', 'nums=[10,9,2,5,3,7,101,18] → Binary search approach → length = 4'),

-- Word Break II (id=54)
(54, 'Brute Force', 'Generate all possible ways to break string, check if all parts are in dictionary.', 'O(2^n)', 'O(2^n)', 's="catsanddog", dict=[...] → Try all breaks → valid combinations'),
(54, 'Improved', 'Use backtracking with pruning: if prefix cant be formed, dont explore further.', 'O(2^n)', 'O(2^n)', 's="catsanddog", dict=[...] → Backtracking with pruning → combinations'),
(54, 'Optimized', 'DP + backtracking: precompute which positions can form valid breaks, then generate.', 'O(2^n)', 'O(2^n)', 's="catsanddog", dict=[...] → DP + backtracking → optimized generation'),

-- Jump Game (id=55)
(55, 'Brute Force', 'Try all possible jumps from each position recursively, check if any path reaches end.', 'O(2^n)', 'O(n)', 'nums=[2,3,1,1,4] → Try all jump paths → true'),
(55, 'Improved', 'Use DP: dp[i] = true if position i is reachable, update based on previous positions.', 'O(n^2)', 'O(n)', 'nums=[2,3,1,1,4] → DP reachability → true'),
(55, 'Optimized', 'Greedy: track maximum reachable position, update while traversing array.', 'O(n)', 'O(1)', 'nums=[2,3,1,1,4] → Greedy max reach → true'),

-- Unique Paths (id=56)
(56, 'Brute Force', 'Use recursion to count all possible paths from top-left to bottom-right.', 'O(2^(m+n))', 'O(m+n)', 'm=3, n=7 → Recursive path counting → 28'),
(56, 'Improved', 'Use 2D DP: dp[i][j] = number of paths to reach cell (i,j).', 'O(m*n)', 'O(m*n)', 'm=3, n=7 → 2D DP → 28'),
(56, 'Optimized', 'Use 1D DP or mathematical combination formula C(m+n-2, m-1) for constant space.', 'O(min(m,n))', 'O(1)', 'm=3, n=7 → Math formula or 1D DP → 28'),

-- Decode Ways (id=57)
(57, 'Brute Force', 'Try all possible ways to decode string recursively, count valid decodings.', 'O(2^n)', 'O(n)', 's="12" → Try all decodings → count = 2'),
(57, 'Improved', 'Use top-down DP with memoization to avoid recalculating subproblems.', 'O(n)', 'O(n)', 's="12" → Memoized recursion → count = 2'),
(57, 'Optimized', 'Bottom-up DP with constant space, keeping only last two values.', 'O(n)', 'O(1)', 's="12" → Space-optimized DP → count = 2'),

-- Minimum Path Sum (id=58)
(58, 'Brute Force', 'Try all possible paths from top-left to bottom-right, return minimum sum.', 'O(2^(m+n))', 'O(m+n)', 'grid=[[1,3,1],[1,5,1],[4,2,1]] → Try all paths → min = 7'),
(58, 'Improved', 'Use 2D DP: dp[i][j] = minimum sum to reach cell (i,j).', 'O(m*n)', 'O(m*n)', 'grid=[[1,3,1],...] → 2D DP → min = 7'),
(58, 'Optimized', 'Use 1D DP or modify input grid in-place to save space.', 'O(m*n)', 'O(1)', 'grid=[[1,3,1],...] → In-place DP → min = 7'),

-- Palindromic Substrings (id=59)
(59, 'Brute Force', 'Check all possible substrings, count how many are palindromes.', 'O(n^3)', 'O(1)', 's="abc" → Check all substrings → count = 3'),
(59, 'Improved', 'Use expand around center approach: for each center, expand outward while palindrome.', 'O(n^2)', 'O(1)', 's="abc" → Expand around centers → count = 3'),
(59, 'Optimized', 'Manachers algorithm for linear time palindrome detection, though complex to implement.', 'O(n)', 'O(n)', 's="abc" → Manachers algorithm → count = 3'),

-- Longest Common Subsequence (id=60)
(60, 'Brute Force', 'Generate all subsequences of both strings, find longest common one.', 'O(2^(m+n))', 'O(max(m,n))', 'text1="abcde", text2="ace" → Generate all subsequences → length = 3'),
(60, 'Improved', 'Use 2D DP: dp[i][j] = LCS length for text1[0:i] and text2[0:j].', 'O(m*n)', 'O(m*n)', 'text1="abcde", text2="ace" → 2D DP → length = 3'),
(60, 'Optimized', 'Use 1D DP with rolling array technique to optimize space complexity.', 'O(m*n)', 'O(min(m,n))', 'text1="abcde", text2="ace" → Space-optimized DP → length = 3'),

-- Implement Stack using Queues (id=61)
(61, 'Brute Force', 'Use two queues: for push, add to queue1; for pop, move all but last from queue1 to queue2.', 'O(n) push', 'O(n)', 'MyStack operations → Use two queues → stack behavior'),
(61, 'Improved', 'Use one queue: for push, add element then rotate queue to bring new element to front.', 'O(n) push', 'O(n)', 'MyStack operations → Single queue with rotation → stack behavior'),
(61, 'Optimized', 'Use one queue with size tracking: push is O(1), pop rotates queue to get last element.', 'O(1) push, O(n) pop', 'O(n)', 'MyStack operations → Optimized single queue → stack behavior'),

-- Daily Temperatures (id=62)
(62, 'Brute Force', 'For each day, scan forward to find next warmer day, calculate difference.', 'O(n^2)', 'O(1)', 'temperatures=[73,74,75,71,69,72,76,73] → Nested loops → [1,1,4,2,1,1,0,0]'),
(62, 'Improved', 'Use stack to store indices, pop when current temperature is warmer than stack top.', 'O(n)', 'O(n)', 'temperatures=[73,74,75,71,69,72,76,73] → Monotonic stack → [1,1,4,2,1,1,0,0]'),
(62, 'Optimized', 'Monotonic stack with optimized operations and early termination conditions.', 'O(n)', 'O(n)', 'temperatures=[73,74,75,71,69,72,76,73] → Optimized stack → [1,1,4,2,1,1,0,0]'),

-- Largest Rectangle in Histogram (id=63)
(63, 'Brute Force', 'For each bar, find maximum rectangle with that bar as the shortest bar.', 'O(n^2)', 'O(1)', 'heights=[2,1,5,6,2,3] → Check each bar as minimum → max area = 10'),
(63, 'Improved', 'Use stack to find previous and next smaller elements for each bar efficiently.', 'O(n)', 'O(n)', 'heights=[2,1,5,6,2,3] → Stack for smaller elements → max area = 10'),
(63, 'Optimized', 'Single pass with stack: calculate area when popping elements from stack.', 'O(n)', 'O(n)', 'heights=[2,1,5,6,2,3] → Single pass stack → max area = 10'),

-- Sliding Window Maximum (id=64)
(64, 'Brute Force', 'For each window, scan all k elements to find maximum value.', 'O(n*k)', 'O(1)', 'nums=[1,3,-1,-3,5,3,6,7], k=3 → Scan each window → [3,3,5,5,6,7]'),
(64, 'Improved', 'Use max heap to store elements with indices, remove expired elements.', 'O(n log k)', 'O(k)', 'nums=[1,3,-1,-3,5,3,6,7], k=3 → Heap approach → [3,3,5,5,6,7]'),
(64, 'Optimized', 'Use deque (double-ended queue) to maintain maximum in current window efficiently.', 'O(n)', 'O(k)', 'nums=[1,3,-1,-3,5,3,6,7], k=3 → Deque approach → [3,3,5,5,6,7]'),

-- Min Stack (id=65)
(65, 'Brute Force', 'Use regular stack, for getMin() scan entire stack to find minimum element.', 'O(n) getMin', 'O(n)', 'MinStack operations → Scan for minimum → O(n) getMin'),
(65, 'Improved', 'Use two stacks: one for values, another for tracking minimum at each level.', 'O(1) all ops', 'O(n)', 'MinStack operations → Two stacks → O(1) all operations'),
(65, 'Optimized', 'Use single stack storing pairs (value, current_min) to save space.', 'O(1) all ops', 'O(n)', 'MinStack operations → Single stack with pairs → O(1) all operations'),

-- Generate Parentheses (id=66)
(66, 'Brute Force', 'Generate all possible combinations of n open and n close parentheses, filter valid ones.', 'O(2^(2n))', 'O(2^(2n))', 'n=3 → Generate all, filter valid → valid combinations'),
(66, 'Improved', 'Use backtracking: only add open parenthesis if count < n, close if count < open count.', 'O(4^n)', 'O(4^n)', 'n=3 → Backtracking with constraints → valid combinations'),
(66, 'Optimized', 'Optimized backtracking with pruning and efficient string building.', 'O(4^n/√n)', 'O(4^n/√n)', 'n=3 → Optimized backtracking → valid combinations'), 


(67, 'Manual Addition',
 'Add bits from right to left, track carry, build result string.',
 'O(n)', 'O(n)',
 'a="11", b="1" → "100"'),

(67, 'Built-in Conversion',
 'Convert binary to decimal, add, convert back to binary string.',
 'O(n)', 'O(1)',
 'a="11", b="1" → "100"'),

(67, 'Bitwise',
 'Simulate binary addition using XOR (sum) and AND+shift (carry).',
 'O(n)', 'O(1)',
 'a="11", b="1" → "100"'),


 (68, 'Greedy Packing',
  'Group words into lines, then distribute spaces evenly.',
  'O(n)', 'O(n)',
  'words=["This","is","an","example"], maxWidth=16 → "This    is    an"'),
 
 (68, 'Two-pass Adjustment',
  'Pack line greedily, then adjust spaces in second pass.',
  'O(n)', 'O(n)',
  'Output lines justified to width'),
 
 (68, 'String Builder',
  'Iteratively append spaces until line length == maxWidth.',
  'O(n)', 'O(n)',
  'Produces fully justified text'),


(69, 'Binary Search',
 'Search square root between 0 and x using binary search.',
 'O(log n)', 'O(1)',
 'x=8 → 2'),

(69, 'Newton’s Method',
 'Iteratively approximate sqrt(x) using Newton iteration.',
 'O(log n)', 'O(1)',
 'x=8 → 2'),

(69, 'Linear Scan',
 'Increment i until i^2 > x, return i-1.',
 'O(√n)', 'O(1)',
 'x=8 → 2'),  


(71, 'Stack',
 'Split by "/", push dirs, pop on "..", skip ".".',
 'O(n)', 'O(n)',
 'path="/a/./b/../../c/" → "/c"'),

(71, 'String Tokenization',
 'Tokenize and rebuild valid path using string builder.',
 'O(n)', 'O(n)',
 'Output canonical path'),

(71, 'Deque',
 'Use deque to manage push/pop more efficiently.',
 'O(n)', 'O(n)',
 'path="/../" → "/"'),

 
(72, 'Recursion',
 'Try insert, delete, replace recursively.',
 'O(3^n)', 'O(n)',
 'word1="horse", word2="ros" → 3'),

(72, 'DP Matrix',
 'dp[i][j] = min of insert, delete, replace.',
 'O(mn)', 'O(mn)',
 'word1="horse", word2="ros" → 3'),

(72, 'Space Optimized DP',
 'Use only 2 rows instead of full matrix.',
 'O(mn)', 'O(min(m,n))',
 'word1="intention", word2="execution" → 5');



(73, 'Brute Force Marking',
 'Scan and mark rows/cols with sentinel, then zero.',
 'O(mn)', 'O(mn)',
 'matrix=[[1,1,1],[1,0,1],[1,1,1]] → [[1,0,1],[0,0,0],[1,0,1]]'),

(73, 'Row/Col Arrays',
 'Use arrays to track zero rows and columns.',
 'O(mn)', 'O(m+n)',
 'Same result'),

(73, 'Constant Space',
 'Use first row/col as markers to achieve O(1) extra space.',
 'O(mn)', 'O(1)',
 'Same result');



(74, 'Staircase Search',
 'Start from top-right, move left or down.',
 'O(m+n)', 'O(1)',
 'matrix=[[1,3,5],[7,9,11]], target=3 → true'),

(74, 'Flatten + Binary Search',
 'Treat as sorted 1D array, do binary search.',
 'O(log mn)', 'O(1)',
 'target=3 → found'),

(74, 'Row Binary Search',
 'Find row via binary search, then binary search row.',
 'O(log m + log n)', 'O(1)',
 'target=3 → found');


(75, 'Counting Sort',
 'Count number of 0s,1s,2s then overwrite array.',
 'O(n)', 'O(1)',
 'nums=[2,0,2,1,1,0] → [0,0,1,1,2,2]'),

(75, 'Two-pass Partition',
 'Move 0s to front, 2s to back in two passes.',
 'O(n)', 'O(1)',
 'Same result'),

(75, 'Dutch National Flag',
 'Three pointers: low, mid, high. Swap accordingly.',
 'O(n)', 'O(1)',
 'Same result');