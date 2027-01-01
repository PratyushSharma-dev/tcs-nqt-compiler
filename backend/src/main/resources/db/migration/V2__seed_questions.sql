-- Q1: Sum of Two Numbers (primary sample problem from specification)
INSERT INTO questions (
    question_number, slug, title, difficulty, marks, topic,
    problem_statement, input_format, output_format, constraints_text,
    sample_input, sample_output, sample_explanation,
    time_limit_ms, memory_limit_kb, comparison_mode
) VALUES (
    1, 'sum-of-two-numbers', 'Sum of Two Numbers', 'Easy', 10, 'Basic I/O & Arithmetic',
    E'Given two integers A and B, calculate and print their sum.\n\nWrite a complete standalone program that reads input from standard input (stdin) and prints the answer to standard output (stdout).',
    E'Two integers A and B separated by a newline.',
    E'Print a single integer representing the sum A + B.',
    E'-10^9 <= A, B <= 10^9',
    E'10\n20',
    E'30',
    E'10 + 20 = 30.',
    2000, 262144, 'TRIM_TRAILING'
);

INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'10\n20\n', '30'),
    (2, E'0\n0\n', '0'),
    (3, E'-15\n7\n', '-8'),
    (4, E'-1000000000\n-1000000000\n', '-2000000000'),
    (5, E'1000000000\n1000000000\n', '2000000000'),
    (6, E'-1000000000\n1000000000\n', '0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = 'sum-of-two-numbers';

-- Q2: Count Greater Prior Elements (classic TCS NQT array problem)
INSERT INTO questions (
    question_number, slug, title, difficulty, marks, topic,
    problem_statement, input_format, output_format, constraints_text,
    sample_input, sample_output, sample_explanation,
    time_limit_ms, memory_limit_kb, comparison_mode
) VALUES (
    2, 'count-greater-prior-elements', 'Count Greater Prior Elements', 'Easy', 15, 'Arrays',
    E'Given an integer array Arr of size N, find the count of elements whose value is strictly greater than all of its prior elements.\n\nNote: The first element of the array is always included in the count because there are no elements before it.',
    E'The first line contains an integer N, the size of the array.\nThe second line contains N space-separated integers representing Arr[0..N-1].',
    E'Print a single integer — the count of elements strictly greater than all elements before them.',
    E'1 <= N <= 10^5\n-10^9 <= Arr[i] <= 10^9',
    E'5\n7 4 8 2 9',
    E'3',
    E'7 is the first element (counted). 8 > 7 (counted). 9 > max(7,4,8,2) (counted). Total = 3.',
    2000, 262144, 'TRIM_TRAILING'
);

INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n7 4 8 2 9\n', '3'),
    (2, E'5\n3 4 5 8 9\n', '5'),
    (3, E'4\n5 5 5 5\n', '1'),
    (4, E'1\n42\n', '1'),
    (5, E'6\n-10 -5 -8 0 -1 12\n', '4'),
    (6, E'6\n10 9 8 7 6 5\n', '1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = 'count-greater-prior-elements';

-- Q3: Push Empty Packets to End (TCS NQT chocolate factory classic)
INSERT INTO questions (
    question_number, slug, title, difficulty, marks, topic,
    problem_statement, input_format, output_format, constraints_text,
    sample_input, sample_output, sample_explanation,
    time_limit_ms, memory_limit_kb, comparison_mode
) VALUES (
    3, 'push-empty-packets-to-end', 'Push Empty Packets to End', 'Easy', 15, 'Arrays & Two Pointers',
    E'A chocolate factory packs chocolates into packets represented by an integer array Arr of size N. An empty packet is represented by 0.\n\nMove all empty packets (0s) to the end of the conveyor belt while maintaining the relative order of all non-empty packets.',
    E'The first line contains an integer N.\nThe second line contains N space-separated integers representing Arr[0..N-1].',
    E'Print the modified array as N space-separated integers on a single line.',
    E'1 <= N <= 10^5\n0 <= Arr[i] <= 10^9',
    E'8\n4 5 0 1 9 0 5 0',
    E'4 5 1 9 5 0 0 0',
    E'Non-zero elements [4, 5, 1, 9, 5] stay in their original relative order, followed by three zeros.',
    2000, 262144, 'TRIM_TRAILING'
);

INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'8\n4 5 0 1 9 0 5 0\n', '4 5 1 9 5 0 0 0'),
    (2, E'6\n6 0 1 8 0 2\n', '6 1 8 2 0 0'),
    (3, E'4\n0 0 0 0\n', '0 0 0 0'),
    (4, E'5\n1 2 3 4 5\n', '1 2 3 4 5'),
    (5, E'5\n0 0 7 0 3\n', '7 3 0 0 0'),
    (6, E'1\n0\n', '0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = 'push-empty-packets-to-end';

-- Q4: Balanced Star and Hash String (TCS NQT string problem)
INSERT INTO questions (
    question_number, slug, title, difficulty, marks, topic,
    problem_statement, input_format, output_format, constraints_text,
    sample_input, sample_output, sample_explanation,
    time_limit_ms, memory_limit_kb, comparison_mode
) VALUES (
    4, 'balanced-star-hash-string', 'Balanced Star and Hash String', 'Easy', 15, 'Strings',
    E'Given a string S consisting of characters ''*'' and ''#'', find the minimum number of characters needed to make the string valid.\n\nA string is considered valid if the count of ''*'' equals the count of ''#''.\n- Print a positive integer if count(''*'') > count(''#'').\n- Print a negative integer if count(''#'') > count(''*'').\n- Print 0 if count(''*'') == count(''#'').\n\nIn short, output count(''*'') - count(''#'').',
    E'A single line containing the string S.',
    E'Print a single integer equal to (number of ''*'') - (number of ''#'').',
    E'1 <= |S| <= 10^5\nS contains only ''*'' and ''#'' characters.',
    E'###***',
    E'0',
    E'There are 3 ''*'' characters and 3 ''#'' characters, so 3 - 3 = 0.',
    2000, 262144, 'TRIM_TRAILING'
);

INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'###***\n', '0'),
    (2, E'****##\n', '2'),
    (3, E'#####**\n', '-3'),
    (4, E'*\n', '1'),
    (5, E'#\n', '-1'),
    (6, E'*#*#*#*#**\n', '2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = 'balanced-star-hash-string';

-- Q5: Matrix Row with Maximum Ones (tests 2D matrix stdin parsing)
INSERT INTO questions (
    question_number, slug, title, difficulty, marks, topic,
    problem_statement, input_format, output_format, constraints_text,
    sample_input, sample_output, sample_explanation,
    time_limit_ms, memory_limit_kb, comparison_mode
) VALUES (
    5, 'matrix-row-max-ones', 'Parking Lot Row with Max Full Slots', 'Medium', 20, 'Matrices',
    E'A parking lot is represented as an R x C binary matrix where 0 denotes an empty slot and 1 denotes an occupied slot.\n\nFind the 1-based index of the row that has the maximum number of occupied slots (1s). If multiple rows tie for the maximum, return the smallest 1-based row index. If every slot in the matrix is 0, print -1.',
    E'The first line contains two space-separated integers R and C.\nEach of the next R lines contains C space-separated integers (each either 0 or 1).',
    E'Print the 1-based index of the row with the maximum count of 1s, or -1 if no row contains a 1.',
    E'1 <= R, C <= 500\nMatrix[i][j] in {0, 1}',
    E'3 3\n0 1 0\n1 1 0\n1 1 1',
    E'3',
    E'Row 1 has 1 one, Row 2 has 2 ones, Row 3 has 3 ones. Maximum is Row 3.',
    2000, 262144, 'TRIM_TRAILING'
);

INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 3\n0 1 0\n1 1 0\n1 1 1\n', '3'),
    (2, E'2 3\n1 0 1\n0 1 1\n', '1'),
    (3, E'2 2\n0 0\n0 0\n', '-1'),
    (4, E'4 4\n0 0 0 1\n0 1 1 0\n1 1 1 0\n0 0 1 1\n', '3'),
    (5, E'1 5\n0 0 1 0 0\n', '1'),
    (6, E'3 4\n0 0 0 0\n0 0 0 1\n0 1 0 0\n', '2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = 'matrix-row-max-ones';

-- Q6: Multi-Case Digit Factorial Sum (tests multiple test cases stdin handling)
INSERT INTO questions (
    question_number, slug, title, difficulty, marks, topic,
    problem_statement, input_format, output_format, constraints_text,
    sample_input, sample_output, sample_explanation,
    time_limit_ms, memory_limit_kb, comparison_mode
) VALUES (
    6, 'multi-case-digit-factorial-sum', 'Digit Factorial Sum (Multi Test Case)', 'Medium', 25, 'Math & Multiple Test Cases',
    E'Given T test cases, each containing a non-negative integer N, compute the sum of the factorials of all decimal digits of N.\n\nRemember: 0! = 1.',
    E'The first line contains an integer T, the number of test cases.\nEach of the next T lines contains a single integer N.',
    E'For each test case, print the sum of the factorials of the digits of N on a new line.',
    E'1 <= T <= 10^4\n0 <= N <= 10^18',
    E'3\n145\n0\n123',
    E'145\n1\n9',
    E'1! + 4! + 5! = 1 + 24 + 120 = 145.\n0! = 1.\n1! + 2! + 3! = 1 + 2 + 6 = 9.',
    2000, 262144, 'TRIM_TRAILING'
);

INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3\n145\n0\n123\n', E'145\n1\n9'),
    (2, E'4\n9\n10\n40585\n99999\n', E'362880\n2\n40585\n1814400'),
    (3, E'1\n1000000000000000000\n', '19'),
    (4, E'5\n1\n2\n3\n4\n5\n', E'1\n2\n6\n24\n120'),
    (5, E'2\n999999999999999999\n2026\n', E'6531840\n725'),
    (6, E'2\n11111\n888\n', E'5\n120960')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = 'multi-case-digit-factorial-sum';
