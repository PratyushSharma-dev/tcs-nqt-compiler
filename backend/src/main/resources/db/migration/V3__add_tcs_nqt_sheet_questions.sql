-- Auto-generated and solver-verified migration adding all 144 coding problems
-- from the TakeUForward TCS NQT Sheet (combined with Q1-Q6 starter set = 150 total).
-- All problem statements and test cases are original stdin/stdout specifications.

-- Q7: Palindrome Number (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (7, E'palindrome-number', E'Palindrome Number', E'Easy', 10, E'Number Logic and Prime Numbers', E'Given an integer N, check whether it reads the same forward and backward. Negative numbers are not palindromes.', E'A single integer N.', E'Print true if N is a palindrome, otherwise print false.', E'-10^9 <= N <= 10^9', E'121', E'true', E'121 reversed is 121.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'121\n', E'true'),
    (2, E'-121\n', E'false'),
    (3, E'10\n', E'false'),
    (4, E'0\n', E'true'),
    (5, E'12321\n', E'true'),
    (6, E'1001\n', E'true')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'palindrome-number';

-- Q8: Check if the Number is Armstrong (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (8, E'check-if-the-number-if-armstrong', E'Check if the Number is Armstrong', E'Easy', 10, E'Number Logic and Prime Numbers', E'Given a non-negative integer N with K digits, check whether N equals the sum of each digit raised to the power K.', E'A single integer N.', E'Print true if N is an Armstrong number, otherwise print false.', E'0 <= N <= 10^9', E'153', E'true', E'1^3 + 5^3 + 3^3 = 153.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'153\n', E'true'),
    (2, E'370\n', E'true'),
    (3, E'9474\n', E'true'),
    (4, E'123\n', E'false'),
    (5, E'0\n', E'true'),
    (6, E'1634\n', E'true')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'check-if-the-number-if-armstrong';

-- Q9: Check if a Number is a Strong Number (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (9, E'check-if-a-number-is-a-strong-number', E'Check if a Number is a Strong Number', E'Easy', 10, E'Number Logic and Prime Numbers', E'A number is Strong (Krishnamurthy) if the sum of the factorials of its digits equals the number itself. Check if N is Strong.', E'A single integer N.', E'Print true if N is a Strong number, otherwise print false.', E'0 <= N <= 10^7', E'145', E'true', E'1! + 4! + 5! = 145.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'145\n', E'true'),
    (2, E'40585\n', E'true'),
    (3, E'1\n', E'true'),
    (4, E'2\n', E'true'),
    (5, E'123\n', E'false'),
    (6, E'0\n', E'false')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'check-if-a-number-is-a-strong-number';

-- Q10: Check for Perfect Number (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (10, E'check-for-perfect-number', E'Check for Perfect Number', E'Easy', 10, E'Number Logic and Prime Numbers', E'A positive integer N is called Perfect if the sum of its proper positive divisors (excluding N itself) equals N. Determine whether N is Perfect.', E'A single integer N.', E'Print true if N is a Perfect number, otherwise print false.', E'1 <= N <= 10^8', E'28', E'true', E'Proper divisors of 28 are 1, 2, 4, 7, 14 and their sum is 28.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'28\n', E'true'),
    (2, E'6\n', E'true'),
    (3, E'496\n', E'true'),
    (4, E'12\n', E'false'),
    (5, E'1\n', E'false'),
    (6, E'8128\n', E'true')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'check-for-perfect-number';

-- Q11: Check if a Number is a Harshad (Niven) Number (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (11, E'check-if-a-number-is-a-harshad-niven-number', E'Check if a Number is a Harshad (Niven) Number', E'Easy', 10, E'Number Logic and Prime Numbers', E'A positive integer N is a Harshad (Niven) number if it is divisible by the sum of its digits. Check whether N is a Harshad number.', E'A single positive integer N.', E'Print true if N is a Harshad number, otherwise print false.', E'1 <= N <= 10^9', E'18', E'true', E'1 + 8 = 9 and 18 is divisible by 9.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'18\n', E'true'),
    (2, E'21\n', E'true'),
    (3, E'19\n', E'false'),
    (4, E'1\n', E'true'),
    (5, E'1729\n', E'true'),
    (6, E'123\n', E'false')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'check-if-a-number-is-a-harshad-niven-number';

-- Q12: Replace All Zeros With Ones (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (12, E'replace-all-zeros-with-ones', E'Replace All Zeros With Ones', E'Easy', 10, E'Number Logic and Prime Numbers', E'Given a non-negative integer N, replace every occurrence of the digit ''0'' with ''1'' and print the resulting integer.', E'A single non-negative integer N.', E'Print the integer after replacing all 0 digits with 1.', E'0 <= N <= 10^18', E'102003', E'112113', E'Every 0 becomes 1.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'102003\n', E'112113'),
    (2, E'0\n', E'1'),
    (3, E'111\n', E'111'),
    (4, E'4000\n', E'4111'),
    (5, E'1000000000\n', E'1111111111'),
    (6, E'905\n', E'915')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'replace-all-zeros-with-ones';

-- Q13: Sum of Digits in a Given Number (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (13, E'sum-of-digits-in-a-given-number', E'Sum of Digits in a Given Number', E'Easy', 10, E'Number Logic and Prime Numbers', E'Given an integer N (which may be negative), compute the sum of all its decimal digits.', E'A single integer N.', E'Print the sum of digits of |N|.', E'-10^18 <= N <= 10^18', E'12345', E'15', E'1 + 2 + 3 + 4 + 5 = 15.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'12345\n', E'15'),
    (2, E'0\n', E'0'),
    (3, E'-987\n', E'24'),
    (4, E'1000000000000000000\n', E'1'),
    (5, E'99999\n', E'45'),
    (6, E'42\n', E'6')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'sum-of-digits-in-a-given-number';

-- Q14: Check if a Large Number is Divisible by 9 (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (14, E'check-if-a-large-number-is-divisible-by-9', E'Check if a Large Number is Divisible by 9', E'Easy', 10, E'Number Logic and Prime Numbers', E'Given a very large integer N (potentially hundreds of digits long), determine whether N is divisible by 9.', E'A single line containing integer N.', E'Print true if N is divisible by 9, otherwise print false.', E'1 <= number of digits <= 10^5', E'27009', E'true', E'A number is divisible by 9 iff the sum of its digits is divisible by 9.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'27009\n', E'true'),
    (2, E'999999999999999999999999\n', E'true'),
    (3, E'12345\n', E'false'),
    (4, E'0\n', E'true'),
    (5, E'18\n', E'true'),
    (6, E'100000000000000000008\n', E'true')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'check-if-a-large-number-is-divisible-by-9';

-- Q15: GCD of Two Numbers (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (15, E'gcd-of-two-numbers', E'GCD of Two Numbers', E'Medium', 15, E'Number Logic and Prime Numbers', E'Given two positive integers A and B, find their Greatest Common Divisor (GCD / HCF).', E'Two space-separated integers A and B.', E'Print a single integer representing gcd(A, B).', E'1 <= A, B <= 10^12', E'12 18', E'6', E'The largest integer dividing both 12 and 18 is 6.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'12 18\n', E'6'),
    (2, E'7 13\n', E'1'),
    (3, E'100 25\n', E'25'),
    (4, E'1 1\n', E'1'),
    (5, E'48 180\n', E'12'),
    (6, E'100000000000 25000000000\n', E'25000000000')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'gcd-of-two-numbers';

-- Q16: LCM of two numbers (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (16, E'lcm-of-two-numbers', E'LCM of two numbers', E'Medium', 15, E'Number Logic and Prime Numbers', E'Given two positive integers A and B, compute their Least Common Multiple (LCM).', E'Two space-separated integers A and B.', E'Print a single integer representing lcm(A, B).', E'1 <= A, B <= 10^9', E'4 6', E'12', E'The smallest positive integer divisible by both 4 and 6 is 12.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 6\n', E'12'),
    (2, E'5 7\n', E'35'),
    (3, E'12 18\n', E'36'),
    (4, E'1 99\n', E'99'),
    (5, E'21 6\n', E'42'),
    (6, E'100000 150000\n', E'300000')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'lcm-of-two-numbers';

-- Q17: Add Two Fractions (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (17, E'add-two-fractions', E'Add Two Fractions', E'Medium', 15, E'Number Logic and Prime Numbers', E'Given two fractions n1/d1 and n2/d2, compute their sum and output it in lowest reduced terms (with a positive denominator).', E'Four space-separated integers: n1 d1 n2 d2.', E'Print the reduced sum as num/den.', E'-10^4 <= n1, n2 <= 10^4\n1 <= d1, d2 <= 10^4', E'1 2 1 3', E'5/6', E'1/2 + 1/3 = 5/6.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'1 2 1 3\n', E'5/6'),
    (2, E'1 4 1 4\n', E'1/2'),
    (3, E'2 3 4 3\n', E'2/1'),
    (4, E'-1 2 1 2\n', E'0/1'),
    (5, E'3 5 7 10\n', E'13/10'),
    (6, E'5 6 7 8\n', E'41/24')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'add-two-fractions';

-- Q18: Divisors of a Number (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (18, E'divisors-of-a-number', E'Divisors of a Number', E'Medium', 15, E'Number Logic and Prime Numbers', E'Given a positive integer N, print all of its positive divisors in strictly ascending order.', E'A single positive integer N.', E'Print all positive divisors separated by single spaces.', E'1 <= N <= 10^9', E'36', E'1 2 3 4 6 9 12 18 36', E'Divisors of 36 are 1, 2, 3, 4, 6, 9, 12, 18, 36.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'36\n', E'1 2 3 4 6 9 12 18 36'),
    (2, E'1\n', E'1'),
    (3, E'17\n', E'1 17'),
    (4, E'12\n', E'1 2 3 4 6 12'),
    (5, E'100\n', E'1 2 4 5 10 20 25 50 100'),
    (6, E'28\n', E'1 2 4 7 14 28')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'divisors-of-a-number';

-- Q19: Permutations in which N people can occupy R seats (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (19, E'permutations-in-which-n-people-can-occupy-r-seats', E'Permutations in which N people can occupy R seats', E'Medium', 15, E'Number Logic and Prime Numbers', E'Find the number of ways N distinct people can occupy R distinct seats, i.e., compute P(N, R) = N! / (N - R)!.', E'Two space-separated integers N and R.', E'Print P(N, R). Print 0 if R > N.', E'0 <= N, R <= 20', E'5 3', E'60', E'5 × 4 × 3 = 60.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5 3\n', E'60'),
    (2, E'6 2\n', E'30'),
    (3, E'4 4\n', E'24'),
    (4, E'5 0\n', E'1'),
    (5, E'3 5\n', E'0'),
    (6, E'10 4\n', E'5040')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'permutations-in-which-n-people-can-occupy-r-seats';

-- Q20: Print all primes till N (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (20, E'print-all-primes-till-n', E'Print all primes till N', E'Medium', 15, E'Number Logic and Prime Numbers', E'Given an integer N, print all prime numbers from 1 up to N (inclusive) in ascending order.', E'A single integer N.', E'Print the primes separated by spaces (print nothing if N < 2).', E'1 <= N <= 10^5', E'20', E'2 3 5 7 11 13 17 19', E'Primes <= 20 are 2, 3, 5, 7, 11, 13, 17, 19.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'20\n', E'2 3 5 7 11 13 17 19'),
    (2, E'2\n', E'2'),
    (3, E'10\n', E'2 3 5 7'),
    (4, E'1\n', E''),
    (5, E'50\n', E'2 3 5 7 11 13 17 19 23 29 31 37 41 43 47'),
    (6, E'100\n', E'2 3 5 7 11 13 17 19 23 29 31 37 41 43 47 53 59 61 67 71 73 79 83 89 97')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'print-all-primes-till-n';

-- Q21: Count primes in range L to R (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (21, E'count-primes-in-range-l-to-r', E'Count primes in range L to R', E'Hard', 25, E'Number Logic and Prime Numbers', E'Given two integers L and R, count how many prime numbers lie in the inclusive range [L, R].', E'Two space-separated integers L and R.', E'Print a single integer count.', E'0 <= L <= R <= 10^6', E'10 30', E'6', E'Primes in [10, 30] are 11, 13, 17, 19, 23, 29 (6 primes).', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'10 30\n', E'6'),
    (2, E'1 10\n', E'4'),
    (3, E'2 2\n', E'1'),
    (4, E'14 16\n', E'0'),
    (5, E'1 100\n', E'25'),
    (6, E'50 150\n', E'20')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-primes-in-range-l-to-r';

-- Q22: Express Number as Sum of Two Primes (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (22, E'express-number-as-sum-of-two-primes', E'Express Number as Sum of Two Primes', E'Medium', 15, E'Number Logic and Prime Numbers', E'Given a positive integer N, check whether N can be expressed as the sum of two prime numbers (p + q = N).', E'A single positive integer N.', E'Print true if such primes p and q exist, otherwise print false.', E'1 <= N <= 10^5', E'34', E'true', E'34 = 3 + 31 (both prime).', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'34\n', E'true'),
    (2, E'11\n', E'false'),
    (3, E'4\n', E'true'),
    (4, E'2\n', E'false'),
    (5, E'74\n', E'true'),
    (6, E'23\n', E'false')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'express-number-as-sum-of-two-primes';

-- Q23: Calculate the Power of a Number using Binary Exponentiation (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (23, E'calculate-the-power-of-a-number-using-binary-exponentiation', E'Calculate the Power of a Number using Binary Exponentiation', E'Medium', 15, E'Number Logic and Prime Numbers', E'Given non-negative integers A, B, and modulus M, compute (A^B) mod M efficiently using binary exponentiation.', E'Three space-separated integers A, B, and M.', E'Print (A^B) mod M.', E'0 <= A <= 10^9\n0 <= B <= 10^12\n1 <= M <= 10^9 + 7', E'2 10 1000', E'24', E'2^10 = 1024, and 1024 mod 1000 = 24.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'2 10 1000\n', E'24'),
    (2, E'3 5 100\n', E'43'),
    (3, E'5 0 7\n', E'1'),
    (4, E'2 50 1000000007\n', E'898961331'),
    (5, E'7 13 13\n', E'7'),
    (6, E'10 9 998244353\n', E'1755647')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'calculate-the-power-of-a-number-using-binary-exponentiation';

-- Q24: Prime factorisation of a Number (Number Logic and Prime Numbers)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (24, E'prime-factorisation-of-a-number', E'Prime factorisation of a Number', E'Medium', 15, E'Number Logic and Prime Numbers', E'Given an integer N >= 2, print its prime factorisation in non-decreasing order (including repeated prime factors).', E'A single integer N.', E'Print prime factors separated by single spaces.', E'2 <= N <= 10^9', E'60', E'2 2 3 5', E'60 = 2 × 2 × 3 × 5.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'60\n', E'2 2 3 5'),
    (2, E'13\n', E'13'),
    (3, E'100\n', E'2 2 5 5'),
    (4, E'2\n', E'2'),
    (5, E'315\n', E'3 3 5 7'),
    (6, E'1024\n', E'2 2 2 2 2 2 2 2 2 2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'prime-factorisation-of-a-number';

-- Q25: Convert Binary to Decimal (Number Representation and Bit Manipulation)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (25, E'convert-binary-to-decimal', E'Convert Binary to Decimal', E'Medium', 15, E'Number Representation and Bit Manipulation', E'Given a binary string consisting of ''0'' and ''1'', convert it to its decimal integer value.', E'A single binary string B.', E'Print the decimal equivalent.', E'1 <= |B| <= 60', E'10110', E'22', E'16 + 4 + 2 = 22.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'10110\n', E'22'),
    (2, E'0\n', E'0'),
    (3, E'1\n', E'1'),
    (4, E'11111111\n', E'255'),
    (5, E'1000000000\n', E'512'),
    (6, E'101010\n', E'42')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'convert-binary-to-decimal';

-- Q26: Convert Decimal to Binary Number (Number Representation and Bit Manipulation)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (26, E'convert-decimal-to-binary-number', E'Convert Decimal to Binary Number', E'Medium', 15, E'Number Representation and Bit Manipulation', E'Given a non-negative integer N, print its binary representation without leading zeros (print 0 if N is 0).', E'A single non-negative integer N.', E'Print the binary string.', E'0 <= N <= 10^18', E'13', E'1101', E'13 in binary is 1101.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'13\n', E'1101'),
    (2, E'0\n', E'0'),
    (3, E'1\n', E'1'),
    (4, E'32\n', E'100000'),
    (5, E'255\n', E'11111111'),
    (6, E'1023\n', E'1111111111')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'convert-decimal-to-binary-number';

-- Q27: Count the Number of Set Bits (Number Representation and Bit Manipulation)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (27, E'count-the-number-of-set-bits', E'Count the Number of Set Bits', E'Easy', 10, E'Number Representation and Bit Manipulation', E'Given a non-negative integer N, count the number of 1-bits (set bits) in its binary representation.', E'A single non-negative integer N.', E'Print the set bit count.', E'0 <= N <= 10^18', E'29', E'4', E'29 is 11101 in binary, which has 4 set bits.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'29\n', E'4'),
    (2, E'0\n', E'0'),
    (3, E'1\n', E'1'),
    (4, E'16\n', E'1'),
    (5, E'1023\n', E'10'),
    (6, E'1000000007\n', E'16')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-the-number-of-set-bits';

-- Q28: Minimum Bit Flips to Convert Number (Number Representation and Bit Manipulation)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (28, E'minimum-bit-flips-to-convert-number', E'Minimum Bit Flips to Convert Number', E'Easy', 10, E'Number Representation and Bit Manipulation', E'Given two non-negative integers start and goal, determine the minimum number of bit flips required to convert start into goal.', E'Two space-separated integers start and goal.', E'Print the minimum number of bit flips.', E'0 <= start, goal <= 10^9', E'10 7', E'3', E'10 (1010) XOR 7 (0111) = 1101 -> 3 flips.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'10 7\n', E'3'),
    (2, E'3 4\n', E'3'),
    (3, E'0 0\n', E'0'),
    (4, E'0 15\n', E'4'),
    (5, E'29 15\n', E'2'),
    (6, E'100 200\n', E'4')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'minimum-bit-flips-to-convert-number';

-- Q29: Single Number - I (Number Representation and Bit Manipulation)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (29, E'single-number---i', E'Single Number - I', E'Easy', 10, E'Number Representation and Bit Manipulation', E'Given an array of N integers where every element appears twice except for one unique element, find and print that single element.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the unique element.', E'1 <= N <= 10^5\n-10^9 <= Arr[i] <= 10^9', E'5\n4 1 2 1 2', E'4', E'Only 4 appears once.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n4 1 2 1 2\n', E'4'),
    (2, E'1\n99\n', E'99'),
    (3, E'3\n2 2 1\n', E'1'),
    (4, E'7\n-5 3 -5 8 3 9 9\n', E'8'),
    (5, E'5\n0 7 0 11 11\n', E'7'),
    (6, E'9\n10 20 30 40 50 40 30 20 10\n', E'50')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'single-number---i';

-- Q30: Count Distinct Bitwise OR Values of Subarrays (Number Representation and Bit Manipulation)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (30, E'count-distinct-bitwise-or-values-of-subarrays', E'Count Distinct Bitwise OR Values of Subarrays', E'Medium', 15, E'Number Representation and Bit Manipulation', E'Given an integer array of size N, count the number of distinct values obtainable by taking the bitwise OR of any contiguous non-empty subarray.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the count of distinct bitwise OR values.', E'1 <= N <= 5 * 10^4\n0 <= Arr[i] <= 10^9', E'3\n1 2 4', E'6', E'Subarray ORs are 1, 2, 3, 4, 6, 7 -> 6 distinct values.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3\n1 2 4\n', E'6'),
    (2, E'1\n5\n', E'1'),
    (3, E'3\n1 1 2\n', E'3'),
    (4, E'4\n1 2 3 4\n', E'5'),
    (5, E'3\n0 0 0\n', E'1'),
    (6, E'5\n8 9 10 11 12\n', E'6')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-distinct-bitwise-or-values-of-subarrays';

-- Q31: Second Largest Element (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (31, E'second-largest-element', E'Second Largest Element', E'Easy', 10, E'Arrays and Rearrangement', E'Given an integer array of size N, find the second largest DISTINCT element. If no such distinct element exists, print -1.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the second largest distinct element or -1.', E'1 <= N <= 10^5\n-10^9 <= Arr[i] <= 10^9', E'6\n12 35 1 10 34 1', E'34', E'Largest is 35; second largest distinct is 34.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n12 35 1 10 34 1\n', E'34'),
    (2, E'3\n5 5 5\n', E'-1'),
    (3, E'1\n10\n', E'-1'),
    (4, E'5\n-5 -2 -10 -2 -1\n', E'-2'),
    (5, E'4\n10 5 10 8\n', E'8'),
    (6, E'5\n1 2 3 4 5\n', E'4')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'second-largest-element';

-- Q32: Find missing number (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (32, E'find-missing-number', E'Find missing number', E'Easy', 10, E'Arrays and Rearrangement', E'Given an integer N and an array containing N distinct numbers chosen from the range 0 to N (inclusive), find the single missing number.', E'First line: integer N.\nSecond line: N space-separated integers from [0..N].', E'Print the missing integer.', E'1 <= N <= 10^5', E'3\n3 0 1', E'2', E'2 is missing from [0, 1, 2, 3].', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3\n3 0 1\n', E'2'),
    (2, E'2\n0 1\n', E'2'),
    (3, E'9\n9 6 4 2 3 5 7 0 1\n', E'8'),
    (4, E'1\n0\n', E'1'),
    (5, E'1\n1\n', E'0'),
    (6, E'5\n1 2 3 4 5\n', E'0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-missing-number';

-- Q33: Move Zeros to End (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (33, E'move-zeros-to-end', E'Move Zeros to End', E'Easy', 10, E'Arrays and Rearrangement', E'Given an integer array of size N, move all zeros to the end while keeping the relative order of non-zero elements unchanged.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the rearranged array as space-separated integers.', E'1 <= N <= 10^5\n-10^9 <= Arr[i] <= 10^9', E'5\n0 1 0 3 12', E'1 3 12 0 0', E'Non-zeros [1, 3, 12] retain their order followed by two 0s.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n0 1 0 3 12\n', E'1 3 12 0 0'),
    (2, E'1\n0\n', E'0'),
    (3, E'4\n1 2 3 4\n', E'1 2 3 4'),
    (4, E'5\n0 0 0 5 0\n', E'5 0 0 0 0'),
    (5, E'6\n-1 0 2 0 -3 4\n', E'-1 2 -3 4 0 0'),
    (6, E'3\n0 0 0\n', E'0 0 0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'move-zeros-to-end';

-- Q34: Remove duplicates from sorted array (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (34, E'remove-duplicates-from-sorted-array', E'Remove duplicates from sorted array', E'Easy', 10, E'Arrays and Rearrangement', E'Given a sorted integer array of size N, remove duplicate elements and print the unique elements in sorted order.', E'First line: integer N.\nSecond line: N space-separated sorted integers.', E'Print the deduplicated elements separated by single spaces.', E'1 <= N <= 10^5\n-10^9 <= Arr[i] <= 10^9', E'7\n1 1 2 2 2 3 3', E'1 2 3', E'Unique elements are 1 2 3.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'7\n1 1 2 2 2 3 3\n', E'1 2 3'),
    (2, E'1\n5\n', E'5'),
    (3, E'4\n7 7 7 7\n', E'7'),
    (4, E'5\n1 2 3 4 5\n', E'1 2 3 4 5'),
    (5, E'6\n-3 -3 -1 0 0 2\n', E'-3 -1 0 2'),
    (6, E'5\n10 10 20 30 30\n', E'10 20 30')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'remove-duplicates-from-sorted-array';

-- Q35: Left Rotate Array by K Places (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (35, E'left-rotate-array', E'Left Rotate Array by K Places', E'Medium', 15, E'Arrays and Rearrangement', E'Given an array of N integers and an integer K, rotate the array to the left by K positions.', E'First line: two space-separated integers N and K.\nSecond line: N space-separated integers.', E'Print the rotated array separated by single spaces.', E'1 <= N <= 10^5\n0 <= K <= 10^9', E'5 2\n1 2 3 4 5', E'3 4 5 1 2', E'Left rotating [1,2,3,4,5] by 2 gives [3,4,5,1,2].', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5 2\n1 2 3 4 5\n', E'3 4 5 1 2'),
    (2, E'5 0\n1 2 3 4 5\n', E'1 2 3 4 5'),
    (3, E'5 7\n1 2 3 4 5\n', E'3 4 5 1 2'),
    (4, E'1 10\n42\n', E'42'),
    (5, E'6 3\n10 20 30 40 50 60\n', E'40 50 60 10 20 30'),
    (6, E'4 4\n7 8 9 10\n', E'7 8 9 10')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'left-rotate-array';

-- Q36: Leaders in an Array (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (36, E'leaders-in-an-array', E'Leaders in an Array', E'Medium', 15, E'Arrays and Rearrangement', E'An element in an array is a leader if it is greater than or equal to every element to its right. Print all leaders in their original left-to-right order.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the leaders separated by single spaces.', E'1 <= N <= 10^5\n-10^9 <= Arr[i] <= 10^9', E'6\n16 17 4 3 5 2', E'17 5 2', E'17, 5, and 2 have no strictly greater element to their right.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n16 17 4 3 5 2\n', E'17 5 2'),
    (2, E'4\n10 20 30 40\n', E'40'),
    (3, E'4\n40 30 20 10\n', E'40 30 20 10'),
    (4, E'5\n5 5 5 5 5\n', E'5 5 5 5 5'),
    (5, E'1\n7\n', E'7'),
    (6, E'5\n-1 -2 -3 -1 -4\n', E'-1 -1 -4')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'leaders-in-an-array';

-- Q37: Union of two sorted arrays (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (37, E'union-of-two-sorted-arrays', E'Union of two sorted arrays', E'Medium', 15, E'Arrays and Rearrangement', E'Given two sorted integer arrays A (size N) and B (size M), print their union containing distinct elements in strictly ascending order.', E'First line: N and M.\nSecond line: N sorted integers (A).\nThird line: M sorted integers (B).', E'Print the distinct union elements separated by spaces.', E'1 <= N, M <= 10^5', E'5 4\n1 2 3 4 5\n2 3 5 6', E'1 2 3 4 5 6', E'Distinct union is 1 2 3 4 5 6.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5 4\n1 2 3 4 5\n2 3 5 6\n', E'1 2 3 4 5 6'),
    (2, E'3 3\n1 1 2\n2 2 3\n', E'1 2 3'),
    (3, E'2 2\n-5 0\n0 5\n', E'-5 0 5'),
    (4, E'1 1\n7\n7\n', E'7'),
    (5, E'3 2\n1 3 5\n2 4\n', E'1 2 3 4 5'),
    (6, E'4 3\n1 2 2 3\n4 5 6\n', E'1 2 3 4 5 6')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'union-of-two-sorted-arrays';

-- Q38: Intersection of two sorted arrays (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (38, E'intersection-of-two-sorted-arrays', E'Intersection of two sorted arrays', E'Medium', 15, E'Arrays and Rearrangement', E'Given two sorted integer arrays A (size N) and B (size M), print their distinct common elements in ascending order. If there are none, print -1.', E'First line: N and M.\nSecond line: N sorted integers (A).\nThird line: M sorted integers (B).', E'Print distinct common elements separated by spaces, or -1.', E'1 <= N, M <= 10^5', E'5 4\n1 2 2 3 4\n2 2 4 6', E'2 4', E'Distinct common elements are 2 and 4.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5 4\n1 2 2 3 4\n2 2 4 6\n', E'2 4'),
    (2, E'3 3\n1 2 3\n4 5 6\n', E'-1'),
    (3, E'4 4\n1 1 1 1\n1 1 2 3\n', E'1'),
    (4, E'3 3\n-5 -2 0\n-2 0 3\n', E'-2 0'),
    (5, E'1 1\n5\n5\n', E'5'),
    (6, E'4 5\n1 3 5 7\n2 3 4 5 8\n', E'3 5')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'intersection-of-two-sorted-arrays';

-- Q39: Merge two sorted arrays without extra space (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (39, E'merge-two-sorted-arrays-without-extra-space', E'Merge two sorted arrays without extra space', E'Medium', 15, E'Arrays and Rearrangement', E'Given two sorted integer arrays A (size N) and B (size M), merge them into a single sorted sequence and print all N + M elements in non-decreasing order.', E'First line: N and M.\nSecond line: N sorted integers (A).\nThird line: M sorted integers (B).', E'Print all N + M elements in non-decreasing order separated by spaces.', E'1 <= N, M <= 10^5', E'4 3\n1 3 5 7\n0 2 6', E'0 1 2 3 5 6 7', E'Merging yields 0 1 2 3 5 6 7.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 3\n1 3 5 7\n0 2 6\n', E'0 1 2 3 5 6 7'),
    (2, E'3 2\n1 2 3\n4 5\n', E'1 2 3 4 5'),
    (3, E'2 2\n5 5\n5 5\n', E'5 5 5 5'),
    (4, E'3 3\n-10 -2 5\n-3 0 8\n', E'-10 -3 -2 0 5 8'),
    (5, E'1 1\n9\n1\n', E'1 9'),
    (6, E'4 4\n1 4 7 8\n2 3 9 10\n', E'1 2 3 4 7 8 9 10')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'merge-two-sorted-arrays-without-extra-space';

-- Q40: Sort an array of 0's 1's and 2's (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (40, E'sort-an-array-of-0''s-1''s-and-2''s', E'Sort an array of 0''s 1''s and 2''s', E'Medium', 15, E'Arrays and Rearrangement', E'Given an array containing only 0s, 1s, and 2s, sort the array in non-decreasing order (Dutch National Flag problem).', E'First line: integer N.\nSecond line: N space-separated integers (each 0, 1, or 2).', E'Print the sorted array separated by spaces.', E'1 <= N <= 10^5', E'6\n2 0 2 1 1 0', E'0 0 1 1 2 2', E'All 0s come first, then 1s, then 2s.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n2 0 2 1 1 0\n', E'0 0 1 1 2 2'),
    (2, E'3\n2 0 1\n', E'0 1 2'),
    (3, E'1\n1\n', E'1'),
    (4, E'5\n0 0 0 0 0\n', E'0 0 0 0 0'),
    (5, E'5\n2 2 1 1 0\n', E'0 1 1 2 2'),
    (6, E'8\n1 2 0 1 2 0 1 0\n', E'0 0 0 1 1 1 2 2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'sort-an-array-of-0''s-1''s-and-2''s';

-- Q41: Rearrange array elements by sign (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (41, E'rearrange-array-elements-by-sign', E'Rearrange array elements by sign', E'Medium', 15, E'Arrays and Rearrangement', E'Given an array of N integers containing equal counts of non-negative (>= 0) and negative (< 0) numbers, rearrange it to alternate starting with a non-negative element while preserving relative order within each sign.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the rearranged array separated by spaces.', E'2 <= N <= 10^5 (N even)', E'6\n3 1 -2 -5 2 -4', E'3 -2 1 -5 2 -4', E'Positives [3,1,2] and negatives [-2,-5,-4] interleave.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n3 1 -2 -5 2 -4\n', E'3 -2 1 -5 2 -4'),
    (2, E'2\n-1 1\n', E'1 -1'),
    (3, E'4\n1 2 -3 -4\n', E'1 -3 2 -4'),
    (4, E'6\n-5 -2 4 9 -1 0\n', E'4 -5 9 -2 0 -1'),
    (5, E'4\n-10 20 -30 40\n', E'20 -10 40 -30'),
    (6, E'6\n5 -1 6 -2 7 -3\n', E'5 -1 6 -2 7 -3')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'rearrange-array-elements-by-sign';

-- Q42: Best time to buy and sell stock (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (42, E'best-time-to-buy-and-sell-stock', E'Best time to buy and sell stock', E'Medium', 15, E'Arrays and Rearrangement', E'Given stock prices for N consecutive days, compute the maximum profit achievable from at most one buy followed by one sell on a later day. If no profit is possible, print 0.', E'First line: integer N.\nSecond line: N space-separated integers (prices).', E'Print the maximum profit.', E'1 <= N <= 10^5\n0 <= price[i] <= 10^9', E'6\n7 1 5 3 6 4', E'5', E'Buy at 1 (day 2) and sell at 6 (day 5) for profit 5.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n7 1 5 3 6 4\n', E'5'),
    (2, E'5\n7 6 4 3 1\n', E'0'),
    (3, E'1\n10\n', E'0'),
    (4, E'5\n1 2 3 4 5\n', E'4'),
    (5, E'4\n5 5 5 5\n', E'0'),
    (6, E'6\n3 8 2 5 1 7\n', E'6')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'best-time-to-buy-and-sell-stock';

-- Q43: Maximum Product of Three Numbers (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (43, E'maximum-product-of-three-numbers', E'Maximum Product of Three Numbers', E'Easy', 10, E'Arrays and Rearrangement', E'Given an integer array of size N (N >= 3), find the maximum product obtainable by multiplying any three elements.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the maximum product of three elements.', E'3 <= N <= 10^5\n-10^4 <= Arr[i] <= 10^4', E'4\n1 2 3 4', E'24', E'2 × 3 × 4 = 24 (remember two large negatives × largest positive can also be maximal).', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4\n1 2 3 4\n', E'24'),
    (2, E'4\n-10 -10 5 2\n', E'500'),
    (3, E'3\n-1 -2 -3\n', E'-6'),
    (4, E'5\n-5 -4 1 2 3\n', E'60'),
    (5, E'4\n0 -1 3 100\n', E'0'),
    (6, E'6\n-100 -2 -3 1 5 6\n', E'1800')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'maximum-product-of-three-numbers';

-- Q44: Find the repeating and missing number (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (44, E'find-the-repeating-and-missing-number', E'Find the repeating and missing number', E'Medium', 15, E'Arrays and Rearrangement', E'Given an array of N integers containing values from 1 to N where one value repeats twice and one value is missing, find both numbers.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print two space-separated integers: repeating missing.', E'2 <= N <= 10^5', E'5\n3 1 2 5 3', E'3 4', E'3 appears twice and 4 is missing.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n3 1 2 5 3\n', E'3 4'),
    (2, E'2\n2 2\n', E'2 1'),
    (3, E'4\n1 1 2 3\n', E'1 4'),
    (4, E'6\n4 3 6 2 1 1\n', E'1 5'),
    (5, E'3\n1 3 3\n', E'3 2'),
    (6, E'5\n5 4 2 1 2\n', E'2 3')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-the-repeating-and-missing-number';

-- Q45: Find the Duplicate Number (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (45, E'find-the-duplicate-number', E'Find the Duplicate Number', E'Medium', 15, E'Arrays and Rearrangement', E'Given an array of N + 1 integers where each integer lies in [1..N] and one number repeats, find and print the duplicate number.', E'First line: array length M (= N + 1).\nSecond line: M space-separated integers.', E'Print the duplicated integer.', E'2 <= M <= 10^5', E'5\n1 3 4 2 2', E'2', E'2 appears more than once.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n1 3 4 2 2\n', E'2'),
    (2, E'5\n3 1 3 4 2\n', E'3'),
    (3, E'2\n1 1\n', E'1'),
    (4, E'6\n2 5 1 4 3 5\n', E'5'),
    (5, E'4\n3 2 1 2\n', E'2'),
    (6, E'7\n6 5 4 3 2 1 4\n', E'4')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-the-duplicate-number';

-- Q46: 3 Sum (Arrays and Rearrangement)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (46, E'3-sum', E'3 Sum', E'Medium', 15, E'Arrays and Rearrangement', E'Given an integer array of size N, find all unique triplets (a, b, c) such that a + b + c = 0. Print each triplet sorted in non-decreasing order, and list triplets lexicographically. If none exist, print NONE.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print each unique triplet on its own line (space-separated), or NONE.', E'3 <= N <= 1000\n-10^5 <= Arr[i] <= 10^5', E'6\n-1 0 1 2 -1 -4', E'-1 -1 2\n-1 0 1', E'Unique zero-sum triplets are (-1, -1, 2) and (-1, 0, 1).', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n-1 0 1 2 -1 -4\n', E'-1 -1 2\n-1 0 1'),
    (2, E'3\n0 1 1\n', E'NONE'),
    (3, E'3\n0 0 0\n', E'0 0 0'),
    (4, E'6\n-2 0 1 1 2 -1\n', E'-2 0 2\n-2 1 1\n-1 0 1'),
    (5, E'4\n-1 -2 3 0\n', E'-2 -1 3'),
    (6, E'5\n0 0 0 0 0\n', E'0 0 0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'3-sum';

-- Q47: Counting Frequencies of Array Elements (Frequency Counting and Hashing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (47, E'counting-frequencies-of-array-elements', E'Counting Frequencies of Array Elements', E'Medium', 15, E'Frequency Counting and Hashing', E'Given an array of N integers, count the frequency of each distinct element and print pairs `value count` sorted by value ascending.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print each distinct value and its frequency on its own line, sorted by value ascending.', E'1 <= N <= 10^5\n-10^9 <= Arr[i] <= 10^9', E'6\n10 5 10 15 10 5', E'5 2\n10 3\n15 1', E'5 appears 2 times, 10 appears 3 times, 15 appears 1 time.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n10 5 10 15 10 5\n', E'5 2\n10 3\n15 1'),
    (2, E'1\n7\n', E'7 1'),
    (3, E'4\n1 2 3 4\n', E'1 1\n2 1\n3 1\n4 1'),
    (4, E'5\n-2 -2 0 1 0\n', E'-2 2\n0 2\n1 1'),
    (5, E'5\n9 9 9 9 9\n', E'9 5'),
    (6, E'7\n4 2 4 1 2 4 3\n', E'1 1\n2 2\n3 1\n4 3')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'counting-frequencies-of-array-elements';

-- Q48: Highest Occurring Element in an Array (Frequency Counting and Hashing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (48, E'highest-occurring-element-in-an-array', E'Highest Occurring Element in an Array', E'Medium', 15, E'Frequency Counting and Hashing', E'Given an array of N integers, find the element that appears most frequently. If multiple elements tie for the highest frequency, print the smallest value.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the most frequent element (smallest on tie).', E'1 <= N <= 10^5', E'6\n1 2 2 3 3 3', E'3', E'3 appears 3 times, the highest frequency.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n1 2 2 3 3 3\n', E'3'),
    (2, E'4\n4 4 2 2\n', E'2'),
    (3, E'1\n99\n', E'99'),
    (4, E'5\n-5 -5 1 1 2\n', E'-5'),
    (5, E'7\n10 20 10 30 20 10 20\n', E'10'),
    (6, E'5\n5 4 3 2 1\n', E'1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'highest-occurring-element-in-an-array';

-- Q49: Find All Non-Repeating Elements in Array (Frequency Counting and Hashing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (49, E'find-all-non-repeating-elements', E'Find All Non-Repeating Elements in Array', E'Medium', 15, E'Frequency Counting and Hashing', E'Given an array of N integers, print all elements that occur exactly once, preserving their original order. If none exist, print -1.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print non-repeating elements separated by spaces, or -1.', E'1 <= N <= 10^5', E'6\n1 2 -1 1 3 1', E'2 -1 3', E'2, -1, and 3 appear only once.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n1 2 -1 1 3 1\n', E'2 -1 3'),
    (2, E'4\n1 1 2 2\n', E'-1'),
    (3, E'1\n42\n', E'42'),
    (4, E'5\n5 4 3 2 1\n', E'5 4 3 2 1'),
    (5, E'7\n8 9 8 10 9 11 12\n', E'10 11 12'),
    (6, E'6\n0 0 0 1 0 2\n', E'1 2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-all-non-repeating-elements';

-- Q50: Find All Repeating Elements in an Array (Frequency Counting and Hashing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (50, E'find-all-repeating-elements-in-an-array', E'Find All Repeating Elements in an Array', E'Medium', 15, E'Frequency Counting and Hashing', E'Given an array of N integers, print all distinct elements that occur more than once, in ascending order. If none exist, print -1.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print repeating distinct elements sorted ascending, or -1.', E'1 <= N <= 10^5', E'8\n1 1 2 3 4 4 5 2', E'1 2 4', E'1, 2, and 4 appear multiple times.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'8\n1 1 2 3 4 4 5 2\n', E'1 2 4'),
    (2, E'4\n1 2 3 4\n', E'-1'),
    (3, E'5\n9 9 9 9 9\n', E'9'),
    (4, E'6\n-3 2 -3 5 2 -3\n', E'-3 2'),
    (5, E'1\n7\n', E'-1'),
    (6, E'7\n4 5 6 4 7 5 8\n', E'4 5')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-all-repeating-elements-in-an-array';

-- Q51: Remove Duplicates from Unsorted Array (Frequency Counting and Hashing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (51, E'remove-duplicates-from-unsorted-array', E'Remove Duplicates from Unsorted Array', E'Easy', 10, E'Frequency Counting and Hashing', E'Given an unsorted array of N integers, remove duplicate occurrences while preserving the order of each element''s first appearance.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print unique elements in order of first appearance.', E'1 <= N <= 10^5', E'8\n2 3 1 9 3 1 3 9', E'2 3 1 9', E'First occurrences are 2, 3, 1, 9.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'8\n2 3 1 9 3 1 3 9\n', E'2 3 1 9'),
    (2, E'4\n5 5 5 5\n', E'5'),
    (3, E'1\n1\n', E'1'),
    (4, E'5\n4 2 5 1 3\n', E'4 2 5 1 3'),
    (5, E'6\n-1 0 -1 2 0 3\n', E'-1 0 2 3'),
    (6, E'7\n7 8 7 9 8 10 9\n', E'7 8 9 10')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'remove-duplicates-from-unsorted-array';

-- Q52: Check if Array is Subset of Another (Frequency Counting and Hashing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (52, E'check-if-array-is-subset-of-another', E'Check if Array is Subset of Another', E'Medium', 15, E'Frequency Counting and Hashing', E'Given two arrays A (size N) and B (size M), check whether every element of B appears in A with at least the same multiplicity.', E'First line: N and M.\nSecond line: N integers (A).\nThird line: M integers (B).', E'Print true if B is a multiset subset of A, otherwise print false.', E'1 <= N, M <= 10^5', E'6 3\n1 3 4 5 2 2\n2 4 2', E'true', E'A contains two 2s and one 4, matching B.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6 3\n1 3 4 5 2 2\n2 4 2\n', E'true'),
    (2, E'5 3\n1 2 3 4 5\n2 2 3\n', E'false'),
    (3, E'3 4\n1 2 3\n1 2 3 4\n', E'false'),
    (4, E'4 1\n10 20 30 40\n30\n', E'true'),
    (5, E'3 2\n-1 -2 -3\n-3 -1\n', E'true'),
    (6, E'4 3\n5 6 7 8\n5 9 6\n', E'false')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'check-if-array-is-subset-of-another';

-- Q53: Find All Symmetric Pairs (Frequency Counting and Hashing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (53, E'find-all-symmetric-pairs', E'Find All Symmetric Pairs', E'Medium', 15, E'Frequency Counting and Hashing', E'Given N ordered pairs (a, b), find all symmetric pairs where both (a, b) and (b, a) appear with a != b. Print each unique pair as `min max` sorted lexicographically, or NONE.', E'First line: integer N.\nNext N lines: two space-separated integers a and b.', E'Print each unique symmetric pair `min max` per line, or NONE.', E'1 <= N <= 10^5', E'5\n1 2\n2 1\n3 4\n4 5\n5 4', E'1 2\n4 5', E'(1,2)-(2,1) and (4,5)-(5,4) form symmetric pairs.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n1 2\n2 1\n3 4\n4 5\n5 4\n', E'1 2\n4 5'),
    (2, E'3\n1 2\n3 4\n5 6\n', E'NONE'),
    (3, E'2\n5 5\n5 5\n', E'NONE'),
    (4, E'4\n10 20\n30 40\n20 10\n40 30\n', E'10 20\n30 40'),
    (5, E'4\n1 3\n3 1\n1 3\n3 1\n', E'1 3'),
    (6, E'3\n-1 2\n2 -1\n0 1\n', E'-1 2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-all-symmetric-pairs';

-- Q54: Two Sum (Frequency Counting and Hashing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (54, E'two-sum', E'Two Sum', E'Easy', 10, E'Frequency Counting and Hashing', E'Given an array of N integers and a target integer T, find two distinct indices i < j such that Arr[i] + Arr[j] = T. If no such pair exists, print -1 -1.', E'First line: N and T.\nSecond line: N space-separated integers.', E'Print the 0-based indices i j, or -1 -1.', E'2 <= N <= 10^5\n-10^9 <= Arr[i], T <= 10^9', E'4 9\n2 7 11 15', E'0 1', E'Arr[0] + Arr[1] = 2 + 7 = 9.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 9\n2 7 11 15\n', E'0 1'),
    (2, E'3 6\n3 2 4\n', E'1 2'),
    (3, E'2 6\n3 3\n', E'0 1'),
    (4, E'4 100\n1 2 3 4\n', E'-1 -1'),
    (5, E'5 -3\n-1 4 -2 7 8\n', E'0 2'),
    (6, E'5 10\n1 9 2 8 5\n', E'0 1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'two-sum';

-- Q55: Majority Element-I (Frequency Counting and Hashing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (55, E'majority-element-i', E'Majority Element-I', E'Medium', 15, E'Frequency Counting and Hashing', E'Given an array of N integers, find the element that appears strictly more than N/2 times. If no majority element exists, print -1.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the majority element or -1.', E'1 <= N <= 10^5', E'7\n2 2 1 1 1 2 2', E'2', E'2 appears 4 times (> 7/2).', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'7\n2 2 1 1 1 2 2\n', E'2'),
    (2, E'3\n3 2 3\n', E'3'),
    (3, E'4\n1 2 3 4\n', E'-1'),
    (4, E'1\n42\n', E'42'),
    (5, E'5\n-1 -1 -1 2 3\n', E'-1'),
    (6, E'6\n1 1 1 2 2 2\n', E'-1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'majority-element-i';

-- Q56: Longest Consecutive Sequence in an Array (Frequency Counting and Hashing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (56, E'longest-consecutive-sequence-in-an-array', E'Longest Consecutive Sequence in an Array', E'Medium', 15, E'Frequency Counting and Hashing', E'Given an unsorted integer array of size N, find the length of the longest sequence of consecutive integers (elements need not be adjacent in the array).', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the length of the longest consecutive sequence.', E'1 <= N <= 10^5\n-10^9 <= Arr[i] <= 10^9', E'6\n100 4 200 1 3 2', E'4', E'The longest consecutive sequence is [1, 2, 3, 4] of length 4.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n100 4 200 1 3 2\n', E'4'),
    (2, E'10\n0 3 7 2 5 8 4 6 0 1\n', E'9'),
    (3, E'1\n9\n', E'1'),
    (4, E'5\n10 20 30 40 50\n', E'1'),
    (5, E'6\n1 2 2 3 3 4\n', E'4'),
    (6, E'5\n-3 -2 -1 0 5\n', E'4')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'longest-consecutive-sequence-in-an-array';

-- Q57: Count Vowels, Consonants, and Spaces in a String (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (57, E'count-vowels-consonants-and-spaces-in-a-string', E'Count Vowels, Consonants, and Spaces in a String', E'Easy', 10, E'Strings and Text processing', E'Given a line of text, count the number of English vowels (a,e,i,o,u case-insensitive), consonants (other letters), and space characters ('' '').', E'A single line of text.', E'Print three space-separated integers: vowels consonants spaces.', E'1 <= |S| <= 10^5', E'Take U Forward', E'5 7 2', E'5 vowels, 7 consonants, and 2 spaces.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'Take U Forward\n', E'5 7 2'),
    (2, E'TCS NQT 2027\n', E'0 6 2'),
    (3, E'aeiouAEIOU\n', E'10 0 0'),
    (4, E'bcdfg\n', E'0 5 0'),
    (5, E'Hello   World!\n', E'3 7 3'),
    (6, E'a b c d e\n', E'2 3 4')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-vowels-consonants-and-spaces-in-a-string';

-- Q58: Find Non-Repeating Characters in a String (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (58, E'find-non-repeating-characters-in-a-string', E'Find Non-Repeating Characters in a String', E'Medium', 15, E'Strings and Text processing', E'Given a string S, print all characters that occur exactly once in their original order (no separators). If none exist, print -1.', E'A single string S.', E'Print the non-repeating characters concatenated, or -1.', E'1 <= |S| <= 10^5', E'google', E'le', E'''l'' and ''e'' appear once in ''google''.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'google\n', E'le'),
    (2, E'aabbcc\n', E'-1'),
    (3, E'tcsnqt\n', E'csnq'),
    (4, E'swiss\n', E'wi'),
    (5, E'x\n', E'x'),
    (6, E'programming\n', E'poain')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-non-repeating-characters-in-a-string';

-- Q59: Maximum Occurring Character in a String (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (59, E'maximum-occurring-character-in-a-string', E'Maximum Occurring Character in a String', E'Medium', 15, E'Strings and Text processing', E'Given a string S, find the character with the maximum frequency. In case of ties, print the lexicographically smallest character.', E'A single non-empty string S.', E'Print the single maximum occurring character.', E'1 <= |S| <= 10^5', E'sample', E'a', E'All characters occur once; smallest is ''a''.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'sample\n', E'a'),
    (2, E'apple\n', E'p'),
    (3, E'zzbaaa\n', E'a'),
    (4, E'abcd\n', E'a'),
    (5, E'aabbbcc\n', E'b'),
    (6, E'TCSNQT\n', E'T')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'maximum-occurring-character-in-a-string';

-- Q60: Remove Characters from First String Present in the Second String (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (60, E'remove-characters-from-first-string-present-in-the-second-string', E'Remove Characters from First String Present in the Second String', E'Medium', 15, E'Strings and Text processing', E'Given two strings S1 and S2, remove every character from S1 that appears anywhere in S2 while preserving the order of remaining characters.', E'First line: string S1.\nSecond line: string S2.', E'Print the filtered version of S1.', E'1 <= |S1|, |S2| <= 10^5', E'abcdef\ncefz', E'abd', E'Removing c, e, f, z from abcdef yields abd.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'abcdef\ncefz\n', E'abd'),
    (2, E'xyzpw\nlmno\n', E'xyzpw'),
    (3, E'hello world\nlo\n', E'he wrd'),
    (4, E'programming\ngrm\n', E'poain'),
    (5, E'aaaa\na\n', E''),
    (6, E'TCSNQT\nTQ\n', E'CSN')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'remove-characters-from-first-string-present-in-the-second-string';

-- Q61: Capitalize First and Last Character of Each Word (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (61, E'capitalize-first-and-last-character-of-each-word', E'Capitalize First and Last Character of Each Word', E'Easy', 10, E'Strings and Text processing', E'Given a sentence of space-separated words, capitalize the first and last character of every word (leave other letters as they are).', E'A single line containing words separated by spaces.', E'Print the transformed sentence with single spaces between words.', E'1 <= |S| <= 10^5', E'take u forward', E'TakE U ForwarD', E'First and last letter of each word are uppercased.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'take u forward\n', E'TakE U ForwarD'),
    (2, E'a b c\n', E'A B C'),
    (3, E'hello world\n', E'HellO WorlD'),
    (4, E'tcs nqt exam\n', E'TcS NqT ExaM'),
    (5, E'coding\n', E'CodinG'),
    (6, E'practice makes perfect\n', E'PracticE MakeS PerfecT')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'capitalize-first-and-last-character-of-each-word';

-- Q62: Change Every Letter with the Next Lexicographic (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (62, E'change-every-letter-with-the-next-lexicographic', E'Change Every Letter with the Next Lexicographic', E'Easy', 10, E'Strings and Text processing', E'Shift every English alphabet letter in string S to the next letter (''z'' wraps to ''a'', ''Z'' wraps to ''A''). Non-alphabetic characters remain unchanged.', E'A single line string S.', E'Print the shifted string.', E'1 <= |S| <= 10^5', E'abcdxyz', E'bcdeyza', E'Each letter shifts forward by 1 with wrap-around.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'abcdxyz\n', E'bcdeyza'),
    (2, E'Java 21!\n', E'Kbwb 21!'),
    (3, E'Zebra\n', E'Afcsb'),
    (4, E'hello world\n', E'ifmmp xpsme'),
    (5, E'XYZ\n', E'YZA'),
    (6, E'aAzZ09\n', E'bBaA09')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'change-every-letter-with-the-next-lexicographic';

-- Q63: Sum of the Numbers in a String (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (63, E'sum-of-the-numbers-in-a-string', E'Sum of the Numbers in a String', E'Medium', 15, E'Strings and Text processing', E'Given an alphanumeric string S, extract all contiguous non-negative integers embedded in S and print their sum.', E'A single string S.', E'Print the integer sum of all numbers inside S.', E'1 <= |S| <= 10^5', E'1xyz23', E'24', E'1 + 23 = 24.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'1xyz23\n', E'24'),
    (2, E'abc\n', E'0'),
    (3, E'12abc34def56\n', E'102'),
    (4, E'a0b0c100\n', E'100'),
    (5, E'99bottles1\n', E'100'),
    (6, E'tcs2026nqt27\n', E'2053')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'sum-of-the-numbers-in-a-string';

-- Q64: Reverse Words in a String II (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (64, E'reverse-words-in-a-string-ii', E'Reverse Words in a String II', E'Medium', 15, E'Strings and Text processing', E'Given a sentence containing words separated by spaces (possibly leading/trailing/multiple spaces), reverse the order of words and join them with single spaces.', E'A single line containing words.', E'Print the sentence with word order reversed.', E'1 <= |S| <= 10^5', E'the sky is blue', E'blue is sky the', E'Words reversed: blue is sky the.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'the sky is blue\n', E'blue is sky the'),
    (2, E'  hello   world  \n', E'world hello'),
    (3, E'single\n', E'single'),
    (4, E'TCS NQT Coding Test\n', E'Test Coding NQT TCS'),
    (5, E'a b c d\n', E'd c b a'),
    (6, E'one two\n', E'two one')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'reverse-words-in-a-string-ii';

-- Q65: Longest Common Prefix (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (65, E'longest-common-prefix', E'Longest Common Prefix', E'Medium', 15, E'Strings and Text processing', E'Given N strings, find the longest common prefix shared among all strings. If no common prefix exists, print -1.', E'First line: integer N.\nNext N lines: one string per line.', E'Print the longest common prefix, or -1.', E'1 <= N <= 1000\n1 <= |S[i]| <= 1000', E'3\nflower\nflow\nflight', E'fl', E'All three strings start with ''fl''.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3\nflower\nflow\nflight\n', E'fl'),
    (2, E'3\ndog\nracecar\ncar\n', E'-1'),
    (3, E'2\nabc\nabcdef\n', E'abc'),
    (4, E'1\nalone\n', E'alone'),
    (5, E'4\ninterview\ninteract\ninternal\ninternet\n', E'inter'),
    (6, E'2\nhello\nworld\n', E'-1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'longest-common-prefix';

-- Q66: Rotate String (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (66, E'rotate-string', E'Rotate String', E'Medium', 15, E'Strings and Text processing', E'Given two strings S and G, check if G can be obtained by rotating S (shifting characters from front to back any number of times).', E'First line: string S.\nSecond line: string G.', E'Print true if G is a rotation of S, otherwise print false.', E'1 <= |S|, |G| <= 10^5', E'abcde\ncdeab', E'true', E'cdeab is abcde left-rotated by 2.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'abcde\ncdeab\n', E'true'),
    (2, E'abcde\nabced\n', E'false'),
    (3, E'aa\naa\n', E'true'),
    (4, E'abc\nabcd\n', E'false'),
    (5, E'hello\nllohe\n', E'true'),
    (6, E'rotation\ntationro\n', E'true')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'rotate-string';

-- Q67: Valid Anagram (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (67, E'valid-anagram', E'Valid Anagram', E'Easy', 10, E'Strings and Text processing', E'Given two strings S and T, check whether T is an anagram of S (exact same character frequencies).', E'First line: string S.\nSecond line: string T.', E'Print true if S and T are anagrams, otherwise print false.', E'1 <= |S|, |T| <= 10^5', E'anagram\nnagaram', E'true', E'Both strings contain identical character counts.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'anagram\nnagaram\n', E'true'),
    (2, E'rat\ncar\n', E'false'),
    (3, E'listen\nsilent\n', E'true'),
    (4, E'a\na\n', E'true'),
    (5, E'ab\na\n', E'false'),
    (6, E'triangle\nintegral\n', E'true')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'valid-anagram';

-- Q68: Find the Position of a Substring within a String (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (68, E'find-the-position-of-a-substring-within-a-string', E'Find the Position of a Substring within a String', E'Medium', 15, E'Strings and Text processing', E'Given a text string S and a pattern string P, find the 0-based index of the first occurrence of P in S. Print -1 if P does not appear in S.', E'First line: string S.\nSecond line: string P.', E'Print the 0-based starting index, or -1.', E'1 <= |S|, |P| <= 10^5', E'takeuforward\nforward', E'5', E'''forward'' starts at index 5.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'takeuforward\nforward\n', E'5'),
    (2, E'hello\nll\n', E'2'),
    (3, E'abcdef\nxyz\n', E'-1'),
    (4, E'aaaaa\nbaa\n', E'-1'),
    (5, E'mississippi\nissip\n', E'4'),
    (6, E'abc\nabc\n', E'0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-the-position-of-a-substring-within-a-string';

-- Q69: Roman to Integer (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (69, E'roman-to-integer', E'Roman to Integer', E'Easy', 10, E'Strings and Text processing', E'Given a valid Roman numeral string S (I, V, X, L, C, D, M), convert it to its decimal integer value.', E'A single Roman numeral string S.', E'Print the integer value.', E'1 <= value <= 3999', E'MCMXCIV', E'1994', E'1000 + 900 + 90 + 4 = 1994.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'MCMXCIV\n', E'1994'),
    (2, E'III\n', E'3'),
    (3, E'LVIII\n', E'58'),
    (4, E'IX\n', E'9'),
    (5, E'XLII\n', E'42'),
    (6, E'MMMCMXCIX\n', E'3999')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'roman-to-integer';

-- Q70: Isomorphic Strings (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (70, E'isomorphic-string', E'Isomorphic Strings', E'Easy', 10, E'Strings and Text processing', E'Two strings S and T are isomorphic if characters in S can be mapped one-to-one (bijectively) to characters in T preserving order. Check if S and T are isomorphic.', E'First line: string S.\nSecond line: string T.', E'Print true if isomorphic, otherwise print false.', E'1 <= |S|, |T| <= 10^5', E'egg\nadd', E'true', E'e->a and g->d forms a bijection.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'egg\nadd\n', E'true'),
    (2, E'foo\nbar\n', E'false'),
    (3, E'paper\ntitle\n', E'true'),
    (4, E'ab\naa\n', E'false'),
    (5, E'badc\nbaba\n', E'false'),
    (6, E'xxy\nzzw\n', E'true')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'isomorphic-string';

-- Q71: Group Words by Anagrams (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (71, E'group-words-by-anagrams', E'Group Words by Anagrams', E'Medium', 15, E'Strings and Text processing', E'Given N lowercase words, group anagrams together. Sort words inside each group alphabetically, and sort groups by their first word.', E'First line: integer N.\nSecond line: N space-separated words.', E'Print each anagram group on its own line (words separated by spaces).', E'1 <= N <= 5000\n1 <= |word| <= 50', E'6\neat tea tan ate nat bat', E'ate eat tea\nbat\nnat tan', E'Anagrams share identical sorted letters.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\neat tea tan ate nat bat\n', E'ate eat tea\nbat\nnat tan'),
    (2, E'1\na\n', E'a'),
    (3, E'5\nabc cba bac def fed\n', E'abc bac cba\ndef fed'),
    (4, E'4\nlisten silent enlist dog\n', E'dog\nenlist listen silent'),
    (5, E'3\none two six\n', E'one\nsix\ntwo'),
    (6, E'4\ncar arc rat tar\n', E'arc car\nrat tar')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'group-words-by-anagrams';

-- Q72: Better Compression of String (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (72, E'better-compression-of-string', E'Better Compression of String', E'Medium', 15, E'Strings and Text processing', E'Given a compressed string of (letter)(positive integer) pairs where letters may repeat, combine frequencies of identical letters and output them sorted alphabetically.', E'A single compressed string S.', E'Print the merged compressed string sorted by character.', E'2 <= |S| <= 10^5', E'a3c9b2c1', E'a3b2c10', E'c appears 9 + 1 = 10 times -> a3b2c10.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'a3c9b2c1\n', E'a3b2c10'),
    (2, E'c2b3a1\n', E'a1b3c2'),
    (3, E'a12b56c1\n', E'a12b56c1'),
    (4, E'z5z10a3\n', E'a3z15'),
    (5, E'b1b1b1\n', E'b3'),
    (6, E'd4a2d1b3a1\n', E'a3b3d5')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'better-compression-of-string';

-- Q73: Longest Palindromic Substring (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (73, E'longest-palindromic-substring', E'Longest Palindromic Substring', E'Medium', 15, E'Strings and Text processing', E'Given a string S, find and print the longest contiguous palindromic substring. In case of a tie in length, print the first (leftmost) one.', E'A single string S.', E'Print the longest palindromic substring.', E'1 <= |S| <= 2000', E'babad', E'bab', E'Both ''bab'' and ''aba'' have length 3; leftmost is ''bab''.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'babad\n', E'bab'),
    (2, E'cbbd\n', E'bb'),
    (3, E'a\n', E'a'),
    (4, E'forgeeksskeegfor\n', E'geeksskeeg'),
    (5, E'abcdef\n', E'a'),
    (6, E'abacdfgdcaba\n', E'aba')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'longest-palindromic-substring';

-- Q74: Palindromic Substrings (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (74, E'palindromic-substrings', E'Palindromic Substrings', E'Medium', 15, E'Strings and Text processing', E'Given a string S, count the total number of contiguous substrings that are palindromes (single characters count as palindromes).', E'A single string S.', E'Print the total count of palindromic substrings.', E'1 <= |S| <= 2000', E'aaa', E'6', E'Palindromes in ''aaa'': a, a, a, aa, aa, aaa (6 total).', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'aaa\n', E'6'),
    (2, E'abc\n', E'3'),
    (3, E'racecar\n', E'10'),
    (4, E'a\n', E'1'),
    (5, E'abba\n', E'6'),
    (6, E'ababa\n', E'9')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'palindromic-substrings';

-- Q75: Convert Digits/Numbers to Words (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (75, E'convert-digits-numbers-to-words', E'Convert Digits/Numbers to Words', E'Hard', 25, E'Strings and Text processing', E'Convert a non-negative integer N (up to billions) into its standard English words representation (Title Case, single spaces, no hyphens or ''and'').', E'A single non-negative integer N.', E'Print N in English words.', E'0 <= N <= 2 * 10^9', E'12345', E'Twelve Thousand Three Hundred Forty Five', E'12345 is Twelve Thousand Three Hundred Forty Five.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'12345\n', E'Twelve Thousand Three Hundred Forty Five'),
    (2, E'0\n', E'Zero'),
    (3, E'42\n', E'Forty Two'),
    (4, E'1000\n', E'One Thousand'),
    (5, E'1000010\n', E'One Million Ten'),
    (6, E'999999999\n', E'Nine Hundred Ninety Nine Million Nine Hundred Ninety Nine Thousand Nine Hundred Ninety Nine')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'convert-digits-numbers-to-words';

-- Q76: Compare version numbers (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (76, E'compare-version-numbers', E'Compare version numbers', E'Medium', 15, E'Strings and Text processing', E'Given two dot-separated version strings V1 and V2, compare them numerically by revision. Print -1 if V1 < V2, 1 if V1 > V2, or 0 if equal.', E'First line: V1.\nSecond line: V2.', E'Print -1, 0, or 1.', E'1 <= |V1|, |V2| <= 500', E'1.01\n1.001', E'0', E'Leading zeros are ignored; 1 == 1 and 01 == 001.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'1.01\n1.001\n', E'0'),
    (2, E'1.0\n1.0.0\n', E'0'),
    (3, E'0.1\n1.1\n', E'-1'),
    (4, E'2.10\n2.2\n', E'1'),
    (5, E'1.0.1\n1\n', E'1'),
    (6, E'1.2.0.3\n1.2.0.3\n', E'0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'compare-version-numbers';

-- Q77: String to Integer (atoi) (Strings and Text processing)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (77, E'string-to-integer-atoi', E'String to Integer (atoi)', E'Medium', 15, E'Strings and Text processing', E'Parse a string into a 32-bit signed integer: skip leading spaces, read optional ''+''/''-'', accumulate contiguous digits until a non-digit, and clamp to [-2^31, 2^31 - 1].', E'A single line string S.', E'Print the parsed 32-bit signed integer.', E'0 <= |S| <= 200', E'   -42abc', E'-42', E'Skip spaces, read ''-'', read digits 42, stop at ''a''.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'   -42abc\n', E'-42'),
    (2, E'4193 with words\n', E'4193'),
    (3, E'words and 987\n', E'0'),
    (4, E'-91283472332\n', E'-2147483648'),
    (5, E'99999999999\n', E'2147483647'),
    (6, E'+123\n', E'123')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'string-to-integer-atoi';

-- Q78: Replace Elements by Their Rank (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (78, E'replace-elements-by-their-rank', E'Replace Elements by Their Rank', E'Medium', 15, E'Sorting and Binary search', E'Given an array of N integers, replace each element with its 1-based rank in the sorted list of distinct elements.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the rank array separated by spaces.', E'1 <= N <= 10^5', E'6\n20 15 26 2 98 6', E'4 3 5 1 6 2', E'Sorted unique values [2,6,15,20,26,98] get ranks 1..6.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n20 15 26 2 98 6\n', E'4 3 5 1 6 2'),
    (2, E'4\n10 10 20 5\n', E'2 2 3 1'),
    (3, E'1\n42\n', E'1'),
    (4, E'5\n5 4 3 2 1\n', E'5 4 3 2 1'),
    (5, E'5\n-5 -1 -5 0 10\n', E'1 2 1 3 4'),
    (6, E'3\n7 7 7\n', E'1 1 1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'replace-elements-by-their-rank';

-- Q79: Sort Elements of an Array by Frequency (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (79, E'sort-elements-of-an-array-by-frequency', E'Sort Elements of an Array by Frequency', E'Medium', 15, E'Sorting and Binary search', E'Sort the array elements by decreasing frequency. If two elements have the same frequency, place the smaller integer first.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the sorted array separated by spaces.', E'1 <= N <= 10^5', E'8\n1 2 3 2 4 3 1 2', E'2 2 2 1 1 3 3 4', E'2 appears 3x; 1 and 3 appear 2x (1 before 3); 4 appears 1x.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'8\n1 2 3 2 4 3 1 2\n', E'2 2 2 1 1 3 3 4'),
    (2, E'5\n5 4 3 2 1\n', E'1 2 3 4 5'),
    (3, E'6\n-1 -1 2 2 2 3\n', E'2 2 2 -1 -1 3'),
    (4, E'1\n9\n', E'9'),
    (5, E'7\n4 4 6 6 2 2 8\n', E'2 2 4 4 6 6 8'),
    (6, E'5\n10 10 10 1 1\n', E'10 10 10 1 1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'sort-elements-of-an-array-by-frequency';

-- Q80: First and last occurrence (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (80, E'first-and-last-occurrence', E'First and last occurrence', E'Medium', 15, E'Sorting and Binary search', E'Given a sorted array of N integers and target X, find the 0-based first and last occurrence indices of X. Print `-1 -1` if X is absent.', E'First line: N and X.\nSecond line: N sorted integers.', E'Print two space-separated integers: first last.', E'1 <= N <= 10^5', E'6 8\n5 7 7 8 8 10', E'3 4', E'8 first appears at index 3 and last at index 4.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6 8\n5 7 7 8 8 10\n', E'3 4'),
    (2, E'6 6\n5 7 7 8 8 10\n', E'-1 -1'),
    (3, E'1 5\n5\n', E'0 0'),
    (4, E'5 2\n2 2 2 2 2\n', E'0 4'),
    (5, E'4 10\n1 3 5 7\n', E'-1 -1'),
    (6, E'7 3\n1 2 3 3 3 4 5\n', E'2 4')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'first-and-last-occurrence';

-- Q81: Count Occurrences in a Sorted Array (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (81, E'count-occurrences-in-a-sorted-array', E'Count Occurrences in a Sorted Array', E'Medium', 15, E'Sorting and Binary search', E'Given a sorted array of N integers and target X, count how many times X appears using binary search.', E'First line: N and X.\nSecond line: N sorted integers.', E'Print the occurrence count.', E'1 <= N <= 10^5', E'7 2\n1 1 2 2 2 2 3', E'4', E'2 occurs 4 times.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'7 2\n1 1 2 2 2 2 3\n', E'4'),
    (2, E'5 4\n1 2 3 5 6\n', E'0'),
    (3, E'1 9\n9\n', E'1'),
    (4, E'4 7\n7 7 7 7\n', E'4'),
    (5, E'6 -1\n-3 -1 -1 0 2 5\n', E'2'),
    (6, E'5 10\n1 2 3 4 5\n', E'0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-occurrences-in-a-sorted-array';

-- Q82: Find square root of a number (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (82, E'find-square-root-of-a-number', E'Find square root of a number', E'Medium', 15, E'Sorting and Binary search', E'Given a non-negative integer N, find floor(sqrt(N)) without using floating-point inaccuracy.', E'A single non-negative integer N.', E'Print floor(sqrt(N)).', E'0 <= N <= 10^16', E'28', E'5', E'5^2 = 25 <= 28 < 36 = 6^2.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'28\n', E'5'),
    (2, E'0\n', E'0'),
    (3, E'1\n', E'1'),
    (4, E'16\n', E'4'),
    (5, E'99\n', E'9'),
    (6, E'1000000000000\n', E'1000000')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-square-root-of-a-number';

-- Q83: Merge Sorting (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (83, E'merge-sorting', E'Merge Sorting', E'Medium', 15, E'Sorting and Binary search', E'Given an array of N integers, sort the array in non-decreasing order using Merge Sort.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the sorted array separated by spaces.', E'1 <= N <= 10^5', E'5\n4 1 3 9 7', E'1 3 4 7 9', E'Sorted ascending order.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n4 1 3 9 7\n', E'1 3 4 7 9'),
    (2, E'1\n5\n', E'5'),
    (3, E'6\n-3 0 2 -10 5 2\n', E'-10 -3 0 2 2 5'),
    (4, E'5\n5 4 3 2 1\n', E'1 2 3 4 5'),
    (5, E'4\n1 2 3 4\n', E'1 2 3 4'),
    (6, E'7\n10 7 8 9 1 5 5\n', E'1 5 5 7 8 9 10')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'merge-sorting';

-- Q84: Sort Threats (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (84, E'sort-threats', E'Sort Threats', E'Medium', 15, E'Sorting and Binary search', E'A security monitor records N integer threat severity scores. Sort the threat scores in descending order (highest severity first).', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the severity scores sorted descending.', E'1 <= N <= 10^5', E'5\n12 5 30 7 18', E'30 18 12 7 5', E'Ordered from highest threat score to lowest.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n12 5 30 7 18\n', E'30 18 12 7 5'),
    (2, E'1\n100\n', E'100'),
    (3, E'4\n1 2 3 4\n', E'4 3 2 1'),
    (4, E'5\n-1 -5 0 10 3\n', E'10 3 0 -1 -5'),
    (5, E'6\n9 9 2 5 5 1\n', E'9 9 5 5 2 1'),
    (6, E'4\n50 50 50 50\n', E'50 50 50 50')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'sort-threats';

-- Q85: K-th Largest element in an array (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (85, E'k-th-largest-element-in-an-array', E'K-th Largest element in an array', E'Hard', 25, E'Sorting and Binary search', E'Given an unsorted integer array of size N and an integer K (1 <= K <= N), find the K-th largest element in sorted order (counting duplicates).', E'First line: N and K.\nSecond line: N space-separated integers.', E'Print the K-th largest element.', E'1 <= K <= N <= 10^5', E'6 2\n3 2 1 5 6 4', E'5', E'Sorted descending: [6, 5, 4, 3, 2, 1]; 2nd largest is 5.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6 2\n3 2 1 5 6 4\n', E'5'),
    (2, E'9 4\n3 2 3 1 2 4 5 5 6\n', E'4'),
    (3, E'1 1\n42\n', E'42'),
    (4, E'5 5\n10 20 30 40 50\n', E'10'),
    (5, E'5 1\n-1 -2 -3 -4 -5\n', E'-1'),
    (6, E'4 2\n7 7 5 5\n', E'7')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'k-th-largest-element-in-an-array';

-- Q86: Search in rotated sorted array-I (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (86, E'search-in-rotated-sorted-array-i', E'Search in rotated sorted array-I', E'Medium', 15, E'Sorting and Binary search', E'Given a distinct-element sorted array rotated at an unknown pivot and a target value T, find the 0-based index of T, or print -1 if absent.', E'First line: N and T.\nSecond line: N space-separated integers.', E'Print the 0-based index of T or -1.', E'1 <= N <= 10^5', E'7 0\n4 5 6 7 0 1 2', E'4', E'0 is located at index 4.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'7 0\n4 5 6 7 0 1 2\n', E'4'),
    (2, E'7 3\n4 5 6 7 0 1 2\n', E'-1'),
    (3, E'1 1\n1\n', E'0'),
    (4, E'1 2\n1\n', E'-1'),
    (5, E'5 5\n5 1 2 3 4\n', E'0'),
    (6, E'6 2\n3 4 5 6 1 2\n', E'5')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'search-in-rotated-sorted-array-i';

-- Q87: Find peak element (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (87, E'find-peak-element', E'Find peak element', E'Medium', 15, E'Sorting and Binary search', E'A peak element is strictly greater than its immediate neighbors (elements outside the array are treated as -infinity). Print the VALUE of the leftmost peak element.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the value of the leftmost peak element.', E'1 <= N <= 10^5', E'4\n1 2 3 1', E'3', E'3 is greater than both 2 and 1.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4\n1 2 3 1\n', E'3'),
    (2, E'5\n1 2 3 4 5\n', E'5'),
    (3, E'5\n5 4 3 2 1\n', E'5'),
    (4, E'1\n10\n', E'10'),
    (5, E'6\n1 3 2 4 1 0\n', E'3'),
    (6, E'3\n2 5 2\n', E'5')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-peak-element';

-- Q88: Koko eating bananas (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (88, E'koko-eating-bananas', E'Koko eating bananas', E'Hard', 25, E'Sorting and Binary search', E'There are N piles of bananas and H hours before the guards return. Find the minimum integer eating speed K (bananas/hour, one pile per hour) to finish all piles within H hours.', E'First line: N and H.\nSecond line: N space-separated integers (pile sizes).', E'Print the minimum integer eating speed K.', E'1 <= N <= H <= 10^5\n1 <= pile[i] <= 10^9', E'4 8\n3 6 7 11', E'4', E'At speed K = 4: ceil(3/4)+ceil(6/4)+ceil(7/4)+ceil(11/4) = 1+2+2+3 = 8 hours.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 8\n3 6 7 11\n', E'4'),
    (2, E'5 5\n30 11 23 4 20\n', E'30'),
    (3, E'5 6\n30 11 23 4 20\n', E'23'),
    (4, E'1 10\n10\n', E'1'),
    (5, E'3 3\n1 2 3\n', E'3'),
    (6, E'4 10\n5 10 15 20\n', E'5')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'koko-eating-bananas';

-- Q89: Book Allocation Problem (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (89, E'book-allocation-problem', E'Book Allocation Problem', E'Hard', 25, E'Sorting and Binary search', E'Given N books with page counts and M students, allocate contiguous books to every student (each gets at least one) to minimize the maximum pages assigned to any student. Print -1 if M > N.', E'First line: N and M.\nSecond line: N space-separated integers (pages).', E'Print the minimized maximum pages, or -1.', E'1 <= N, M <= 10^5\n1 <= pages[i] <= 10^6', E'4 2\n12 34 67 90', E'113', E'Split [12, 34, 67] and [90] -> max pages = 113.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 2\n12 34 67 90\n', E'113'),
    (2, E'3 4\n10 20 30\n', E'-1'),
    (3, E'4 4\n10 20 30 40\n', E'40'),
    (4, E'5 2\n25 46 28 49 24\n', E'99'),
    (5, E'1 1\n55\n', E'55'),
    (6, E'4 1\n10 20 30 40\n', E'100')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'book-allocation-problem';

-- Q90: Count Inversions (Sorting and Binary search)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (90, E'count-inversions', E'Count Inversions', E'Hard', 25, E'Sorting and Binary search', E'Count the number of inversion pairs (i, j) in an array such that i < j and Arr[i] > Arr[j].', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the inversion count (use 64-bit integer).', E'1 <= N <= 10^5', E'5\n5 3 2 4 1', E'8', E'There are 8 pairs (i < j) with Arr[i] > Arr[j].', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n5 3 2 4 1\n', E'8'),
    (2, E'4\n1 2 3 4\n', E'0'),
    (3, E'4\n4 3 2 1\n', E'6'),
    (4, E'1\n7\n', E'0'),
    (5, E'5\n2 4 1 3 5\n', E'3'),
    (6, E'5\n1 1 1 1 1\n', E'0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-inversions';

-- Q91: Finding Equilibrium Index in an Array (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (91, E'finding-equilibrium-index-in-an-array', E'Finding Equilibrium Index in an Array', E'Easy', 10, E'Prefix sums and Sliding Windows', E'Find the smallest 0-based equilibrium index i where the sum of elements strictly left of i equals the sum strictly right of i. Print -1 if none exists.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the smallest 0-based equilibrium index, or -1.', E'1 <= N <= 10^5', E'5\n2 3 -1 8 4', E'3', E'At index 3, left sum (2+3-1=4) == right sum (4).', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n2 3 -1 8 4\n', E'3'),
    (2, E'3\n1 -1 4\n', E'2'),
    (3, E'4\n1 2 3 4\n', E'-1'),
    (4, E'1\n99\n', E'0'),
    (5, E'6\n-7 1 5 2 -4 3\n', E'3'),
    (6, E'5\n0 0 0 0 0\n', E'0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'finding-equilibrium-index-in-an-array';

-- Q92: Max Odd Numbers in K Window (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (92, E'max-odd-numbers-in-k-window', E'Max Odd Numbers in K Window', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given an array of N integers and window size K, find the maximum number of odd integers inside any contiguous subarray of length K.', E'First line: N and K.\nSecond line: N space-separated integers.', E'Print the maximum count of odd numbers in a window of size K.', E'1 <= K <= N <= 10^5', E'6 3\n2 1 3 4 5 7', E'2', E'Windows [1,3,4] and [4,5,7] contain 2 odd numbers.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6 3\n2 1 3 4 5 7\n', E'2'),
    (2, E'4 2\n2 4 6 8\n', E'0'),
    (3, E'5 5\n1 3 5 7 9\n', E'5'),
    (4, E'5 1\n2 2 3 2 2\n', E'1'),
    (5, E'6 2\n-1 -3 2 4 -5 -7\n', E'2'),
    (6, E'4 3\n1 2 1 2\n', E'2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'max-odd-numbers-in-k-window';

-- Q93: Diet Plan Performance (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (93, E'diet-plan-performance', E'Diet Plan Performance', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given daily calories over N days, window size K, lower threshold L, and upper threshold U: for every contiguous K-day window, gain +1 point if sum > U, -1 if sum < L, else 0. Print total points.', E'First line: N K L U.\nSecond line: N space-separated integers.', E'Print the net total points.', E'1 <= K <= N <= 10^5', E'5 1 3 3\n1 2 3 4 5', E'0', E'Windows: 1(-1), 2(-1), 3(0), 4(+1), 5(+1) -> total 0.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5 1 3 3\n1 2 3 4 5\n', E'0'),
    (2, E'2 2 0 1\n3 2\n', E'1'),
    (3, E'4 2 3 3\n6 5 0 0\n', E'1'),
    (4, E'3 3 10 20\n5 5 5\n', E'0'),
    (5, E'4 2 5 10\n1 2 3 4\n', E'-1'),
    (6, E'5 2 1 100\n10 20 30 40 50\n', E'0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'diet-plan-performance';

-- Q94: Distinct Numbers in Each Subarray (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (94, E'distinct-numbers-in-each-subarray', E'Distinct Numbers in Each Subarray', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given an integer array of size N and window size K, print the count of distinct elements in every contiguous window of length K.', E'First line: N and K.\nSecond line: N space-separated integers.', E'Print N - K + 1 space-separated counts.', E'1 <= K <= N <= 10^5', E'7 4\n1 2 1 3 4 2 3', E'3 4 4 3', E'Distinct counts are 3, 4, 4, 3.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'7 4\n1 2 1 3 4 2 3\n', E'3 4 4 3'),
    (2, E'4 2\n1 1 1 1\n', E'1 1 1'),
    (3, E'5 1\n5 4 3 2 1\n', E'1 1 1 1 1'),
    (4, E'5 5\n1 2 2 3 4\n', E'4'),
    (5, E'6 3\n-1 -1 0 1 0 -1\n', E'2 3 2 3'),
    (6, E'5 2\n1 2 1 2 1\n', E'2 2 2 2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'distinct-numbers-in-each-subarray';

-- Q95: Kadane's Algorithm (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (95, E'kadane''s-algorithm', E'Kadane''s Algorithm', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given an integer array of size N (may contain negative numbers), find the maximum possible sum of any non-empty contiguous subarray.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the maximum subarray sum.', E'1 <= N <= 10^5\n-10^9 <= Arr[i] <= 10^9', E'9\n-2 1 -3 4 -1 2 1 -5 4', E'6', E'Subarray [4, -1, 2, 1] has the maximum sum of 6.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'9\n-2 1 -3 4 -1 2 1 -5 4\n', E'6'),
    (2, E'3\n-5 -2 -9\n', E'-2'),
    (3, E'1\n7\n', E'7'),
    (4, E'5\n1 2 3 4 5\n', E'15'),
    (5, E'6\n5 -2 3 4 -10 8\n', E'10'),
    (6, E'4\n0 -1 0 -2\n', E'0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'kadane''s-algorithm';

-- Q96: Count subarrays with given sum (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (96, E'count-subarrays-with-given-sum', E'Count subarrays with given sum', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given an integer array of size N (may include negatives and zeros) and integer K, count the total number of contiguous subarrays whose sum equals K.', E'First line: N and K.\nSecond line: N space-separated integers.', E'Print the subarray count.', E'1 <= N <= 10^5', E'3 2\n1 1 1', E'2', E'[1,1] at (0..1) and (1..2) -> 2 subarrays.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 2\n1 1 1\n', E'2'),
    (2, E'3 3\n1 2 3\n', E'2'),
    (3, E'5 0\n0 0 0 0 0\n', E'15'),
    (4, E'5 0\n1 -1 1 -1 1\n', E'6'),
    (5, E'4 5\n1 2 3 4\n', E'1'),
    (6, E'6 3\n3 1 -1 2 1 -2\n', E'4')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-subarrays-with-given-sum';

-- Q97: Longest subarray with sum K (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (97, E'longest-subarray-with-sum-k', E'Longest subarray with sum K', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given an integer array of size N (may include negatives and zeros) and target K, find the length of the longest contiguous subarray summing to K. Print 0 if none exists.', E'First line: N and K.\nSecond line: N space-separated integers.', E'Print the maximum length (or 0).', E'1 <= N <= 10^5', E'5 5\n10 5 2 7 1', E'1', E'[5] has sum 5 and length 1.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5 5\n10 5 2 7 1\n', E'1'),
    (2, E'6 15\n10 5 2 7 1 -10\n', E'6'),
    (3, E'5 1\n-1 1 1 -1 1\n', E'5'),
    (4, E'4 100\n1 2 3 4\n', E'0'),
    (5, E'4 0\n0 0 0 0\n', E'4'),
    (6, E'5 3\n1 1 1 -1 1\n', E'5')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'longest-subarray-with-sum-k';

-- Q98: Largest Subarray with Sum 0 (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (98, E'largest-subarray-with-sum-0', E'Largest Subarray with Sum 0', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given an integer array of size N, find the length of the longest contiguous subarray whose elements sum to 0. Print 0 if none exists.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the length of the longest zero-sum subarray.', E'1 <= N <= 10^5', E'8\n15 -2 2 -8 1 7 10 23', E'5', E'[-2, 2, -8, 1, 7] sums to 0 with length 5.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'8\n15 -2 2 -8 1 7 10 23\n', E'5'),
    (2, E'3\n1 2 3\n', E'0'),
    (3, E'1\n0\n', E'1'),
    (4, E'4\n-1 1 -1 1\n', E'4'),
    (5, E'5\n4 -2 -2 0 1\n', E'4'),
    (6, E'6\n2 -1 -1 3 -3 0\n', E'6')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'largest-subarray-with-sum-0';

-- Q99: Count of Subarrays with Sum Divisible by K (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (99, E'count-of-subarrays-with-sum-divisible-by-k', E'Count of Subarrays with Sum Divisible by K', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given an integer array of size N and positive integer K, count the number of contiguous subarrays whose sum is divisible by K.', E'First line: N and K.\nSecond line: N space-separated integers.', E'Print the count of subarrays divisible by K.', E'1 <= N <= 10^5\n1 <= K <= 10^5', E'6 5\n4 5 0 -2 -3 1', E'7', E'There are 7 subarrays whose sum is divisible by 5.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6 5\n4 5 0 -2 -3 1\n', E'7'),
    (2, E'1 9\n5\n', E'0'),
    (3, E'4 2\n1 2 3 4\n', E'4'),
    (4, E'5 3\n3 6 9 12 15\n', E'15'),
    (5, E'4 5\n-1 2 9 -2\n', E'1'),
    (6, E'3 1\n1 2 3\n', E'6')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-of-subarrays-with-sum-divisible-by-k';

-- Q100: Binary Subarrays With Sum (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (100, E'binary-subarrays-with-sum', E'Binary Subarrays With Sum', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given a binary array (0s and 1s) of size N and an integer goal S, count the number of non-empty contiguous subarrays with sum exactly S.', E'First line: N and S.\nSecond line: N space-separated binary integers.', E'Print the count of matching subarrays.', E'1 <= N <= 10^5\n0 <= S <= N', E'5 2\n1 0 1 0 1', E'4', E'Four subarrays have sum exactly 2.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5 2\n1 0 1 0 1\n', E'4'),
    (2, E'5 0\n0 0 0 0 0\n', E'15'),
    (3, E'4 1\n1 1 1 1\n', E'4'),
    (4, E'6 3\n1 0 1 1 0 1\n', E'4'),
    (5, E'3 5\n1 0 1\n', E'0'),
    (6, E'1 1\n1\n', E'1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'binary-subarrays-with-sum';

-- Q101: Longest Substring Without Repeating Characters (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (101, E'longest-substring-without-repeating-characters', E'Longest Substring Without Repeating Characters', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given a string S, find the length of the longest contiguous substring containing all distinct characters.', E'A single line string S.', E'Print the maximum length.', E'0 <= |S| <= 10^5', E'abcabcbb', E'3', E'''abc'' has length 3.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'abcabcbb\n', E'3'),
    (2, E'bbbbb\n', E'1'),
    (3, E'pwwkew\n', E'3'),
    (4, E'abcdef\n', E'6'),
    (5, E'a\n', E'1'),
    (6, E'dvdf\n', E'3')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'longest-substring-without-repeating-characters';

-- Q102: Max Consecutive Ones III (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (102, E'max-consecutive-ones-iii', E'Max Consecutive Ones III', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given a binary array of size N and integer K, return the maximum number of consecutive 1s achievable if you may flip at most K zeros to ones.', E'First line: N and K.\nSecond line: N space-separated binary integers.', E'Print the maximum consecutive 1s length.', E'1 <= N <= 10^5\n0 <= K <= N', E'11 2\n1 1 1 0 0 0 1 1 1 1 0', E'6', E'Flip two zeros to get a window of 6 consecutive 1s.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'11 2\n1 1 1 0 0 0 1 1 1 1 0\n', E'6'),
    (2, E'5 0\n1 0 1 1 0\n', E'2'),
    (3, E'4 4\n0 0 0 0\n', E'4'),
    (4, E'6 1\n1 1 0 1 1 1\n', E'6'),
    (5, E'3 0\n0 0 0\n', E'0'),
    (6, E'8 2\n0 1 0 1 0 1 0 1\n', E'5')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'max-consecutive-ones-iii';

-- Q103: Maximum Product Subarray in an Array (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (103, E'maximum-product-subarray-in-an-array', E'Maximum Product Subarray in an Array', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given an integer array of size N (may include negatives and zeros), find the contiguous non-empty subarray with the largest product.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the maximum product.', E'1 <= N <= 10^5', E'4\n2 3 -2 4', E'6', E'[2, 3] yields the maximum product of 6.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4\n2 3 -2 4\n', E'6'),
    (2, E'3\n-2 0 -1\n', E'0'),
    (3, E'1\n-5\n', E'-5'),
    (4, E'5\n-2 3 -4 0 2\n', E'24'),
    (5, E'4\n-1 -2 -3 -4\n', E'24'),
    (6, E'5\n0 2 0 -3 -4\n', E'12')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'maximum-product-subarray-in-an-array';

-- Q104: Count subarrays with given xor K (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (104, E'count-subarrays-with-given-xor-k', E'Count subarrays with given xor K', E'Hard', 25, E'Prefix sums and Sliding Windows', E'Given an array of N integers and target integer K, count the number of contiguous subarrays whose bitwise XOR equals K.', E'First line: N and K.\nSecond line: N space-separated integers.', E'Print the count of subarrays.', E'1 <= N <= 10^5', E'5 6\n4 2 2 6 4', E'4', E'Subarrays [4,2], [4,2,2,6,4], [2,2,6], [6] have XOR 6.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5 6\n4 2 2 6 4\n', E'4'),
    (2, E'4 5\n5 6 7 8\n', E'1'),
    (3, E'3 0\n0 0 0\n', E'6'),
    (4, E'4 0\n1 1 1 1\n', E'4'),
    (5, E'5 3\n1 2 3 2 1\n', E'5'),
    (6, E'1 7\n7\n', E'1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-subarrays-with-given-xor-k';

-- Q105: Longest Substring With At Most K Distinct Characters (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (105, E'longest-substring-with-at-most-k-distinct-characters', E'Longest Substring With At Most K Distinct Characters', E'Hard', 25, E'Prefix sums and Sliding Windows', E'Given an integer K and a string S, find the length of the longest contiguous substring that contains at most K distinct characters.', E'First line: integer K.\nSecond line: string S.', E'Print the maximum length.', E'0 <= K <= 100\n1 <= |S| <= 10^5', E'2\neceba', E'3', E'''ece'' has length 3 with 2 distinct characters.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'2\neceba\n', E'3'),
    (2, E'1\naa\n', E'2'),
    (3, E'0\nabcde\n', E'0'),
    (4, E'3\naabbccdd\n', E'6'),
    (5, E'2\nabaccc\n', E'4'),
    (6, E'5\nabc\n', E'3')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'longest-substring-with-at-most-k-distinct-characters';

-- Q106: Maximum Points You Can Obtain from Cards (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (106, E'maximum-points-you-can-obtain-from-cards-', E'Maximum Points You Can Obtain from Cards', E'Medium', 15, E'Prefix sums and Sliding Windows', E'Given N cards in a row with point values and integer K, you may take exactly K cards from either the front or the back. Find the maximum total score.', E'First line: N and K.\nSecond line: N space-separated integers.', E'Print the maximum obtainable points.', E'1 <= K <= N <= 10^5', E'7 3\n1 2 3 4 5 6 1', E'12', E'Take 1, 6, 5 from the right end for score 12.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'7 3\n1 2 3 4 5 6 1\n', E'12'),
    (2, E'3 2\n2 2 2\n', E'4'),
    (3, E'7 7\n9 7 7 9 7 7 9\n', E'55'),
    (4, E'5 1\n10 1 2 3 4\n', E'10'),
    (5, E'6 3\n100 1 1 1 50 60\n', E'210'),
    (6, E'4 2\n5 100 1 2\n', E'105')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'maximum-points-you-can-obtain-from-cards-';

-- Q107: Sliding Window Maximum (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (107, E'sliding-window-maximum', E'Sliding Window Maximum', E'Hard', 25, E'Prefix sums and Sliding Windows', E'Given an integer array of size N and window size K, find the maximum element in each contiguous sliding window of length K.', E'First line: N and K.\nSecond line: N space-separated integers.', E'Print the N - K + 1 window maxima separated by spaces.', E'1 <= K <= N <= 10^5', E'8 3\n1 3 -1 -3 5 3 6 7', E'3 3 5 5 6 7', E'Window maxima are 3, 3, 5, 5, 6, 7.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'8 3\n1 3 -1 -3 5 3 6 7\n', E'3 3 5 5 6 7'),
    (2, E'1 1\n5\n', E'5'),
    (3, E'5 5\n4 2 9 1 3\n', E'9'),
    (4, E'5 2\n5 4 3 2 1\n', E'5 4 3 2'),
    (5, E'6 3\n-5 -2 -8 -1 -4 -3\n', E'-2 -1 -1 -1'),
    (6, E'4 2\n2 2 2 2\n', E'2 2 2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'sliding-window-maximum';

-- Q108: Minimum Window Substring (Prefix sums and Sliding Windows)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (108, E'minimum-window-substring-', E'Minimum Window Substring', E'Hard', 25, E'Prefix sums and Sliding Windows', E'Given strings S and T, find the shortest contiguous substring of S that contains every character of T (including multiplicity). If none exists, print -1.', E'First line: string S.\nSecond line: string T.', E'Print the minimum window substring, or -1.', E'1 <= |S|, |T| <= 10^5', E'ADOBECODEBANC\nABC', E'BANC', E'''BANC'' is the shortest window containing A, B, and C.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'ADOBECODEBANC\nABC\n', E'BANC'),
    (2, E'a\na\n', E'a'),
    (3, E'a\naa\n', E'-1'),
    (4, E'cabwefgewcwaefgcf\ncae\n', E'cwae'),
    (5, E'abcdef\nxyz\n', E'-1'),
    (6, E'abbcabc\nabc\n', E'bca')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'minimum-window-substring-';

-- Q109: Find row with maximum 1's (Matrices)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (109, E'find-row-with-maximum-1''s', E'Find row with maximum 1''s', E'Medium', 15, E'Matrices', E'Given an R x C binary matrix where rows are sorted (0s followed by 1s), print the 0-based index of the row with the most 1s (smallest index on tie, -1 if all zeros).', E'First line: R and C.\nNext R lines: C binary integers each.', E'Print the 0-based row index, or -1.', E'1 <= R, C <= 500', E'3 3\n0 1 1\n0 0 1\n1 1 1', E'2', E'Row 2 (0-based) contains three 1s.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 3\n0 1 1\n0 0 1\n1 1 1\n', E'2'),
    (2, E'2 3\n0 0 0\n0 0 0\n', E'-1'),
    (3, E'3 4\n0 0 1 1\n0 1 1 1\n0 1 1 1\n', E'1'),
    (4, E'1 3\n0 1 1\n', E'0'),
    (5, E'3 2\n0 0\n0 1\n1 1\n', E'2'),
    (6, E'2 2\n1 1\n0 0\n', E'0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'find-row-with-maximum-1''s';

-- Q110: Print the matrix in spiral manner (Matrices)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (110, E'print-the-matrix-in-spiral-manner', E'Print the matrix in spiral manner', E'Medium', 15, E'Matrices', E'Given an R x C matrix, print all of its elements in clockwise spiral traversal order starting from the top-left corner.', E'First line: R and C.\nNext R lines: C space-separated integers each.', E'Print all R * C elements in spiral order separated by spaces.', E'1 <= R, C <= 200', E'3 3\n1 2 3\n4 5 6\n7 8 9', E'1 2 3 6 9 8 7 4 5', E'Spiral order: 1 2 3 6 9 8 7 4 5.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 3\n1 2 3\n4 5 6\n7 8 9\n', E'1 2 3 6 9 8 7 4 5'),
    (2, E'3 4\n1 2 3 4\n5 6 7 8\n9 10 11 12\n', E'1 2 3 4 8 12 11 10 9 5 6 7'),
    (3, E'1 4\n1 2 3 4\n', E'1 2 3 4'),
    (4, E'4 1\n1\n2\n3\n4\n', E'1 2 3 4'),
    (5, E'1 1\n42\n', E'42'),
    (6, E'2 2\n1 2\n3 4\n', E'1 2 4 3')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'print-the-matrix-in-spiral-manner';

-- Q111: Rotate matrix by 90 degrees (Matrices)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (111, E'rotate-matrix-by-90-degrees', E'Rotate matrix by 90 degrees', E'Medium', 15, E'Matrices', E'Given an N x N square matrix, rotate it 90 degrees clockwise and print the rotated matrix.', E'First line: integer N.\nNext N lines: N space-separated integers each.', E'Print N lines of N space-separated integers.', E'1 <= N <= 200', E'3\n1 2 3\n4 5 6\n7 8 9', E'7 4 1\n8 5 2\n9 6 3', E'First column bottom-to-top becomes first row.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3\n1 2 3\n4 5 6\n7 8 9\n', E'7 4 1\n8 5 2\n9 6 3'),
    (2, E'2\n1 2\n3 4\n', E'3 1\n4 2'),
    (3, E'1\n7\n', E'7'),
    (4, E'4\n1 2 3 4\n5 6 7 8\n9 10 11 12\n13 14 15 16\n', E'13 9 5 1\n14 10 6 2\n15 11 7 3\n16 12 8 4'),
    (5, E'2\n5 6\n7 8\n', E'7 5\n8 6'),
    (6, E'3\n0 1 0\n0 0 1\n1 0 0\n', E'1 0 0\n0 0 1\n0 1 0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'rotate-matrix-by-90-degrees';

-- Q112: Set Matrix Zeroes (Matrices)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (112, E'set-matrix-zeroes', E'Set Matrix Zeroes', E'Medium', 15, E'Matrices', E'Given an R x C integer matrix, if any element is 0, set its entire row and column to 0.', E'First line: R and C.\nNext R lines: C space-separated integers each.', E'Print the modified R x C matrix.', E'1 <= R, C <= 200', E'3 3\n1 1 1\n1 0 1\n1 1 1', E'1 0 1\n0 0 0\n1 0 1', E'Middle row and column become all zeros.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 3\n1 1 1\n1 0 1\n1 1 1\n', E'1 0 1\n0 0 0\n1 0 1'),
    (2, E'3 4\n0 1 2 0\n3 4 5 2\n1 3 1 5\n', E'0 0 0 0\n0 4 5 0\n0 3 1 0'),
    (3, E'2 2\n1 2\n3 4\n', E'1 2\n3 4'),
    (4, E'1 3\n1 0 3\n', E'0 0 0'),
    (5, E'2 1\n0\n5\n', E'0\n0'),
    (6, E'3 3\n1 2 3\n4 5 6\n7 8 0\n', E'1 2 0\n4 5 0\n0 0 0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'set-matrix-zeroes';

-- Q113: Search in a 2D Matrix (Matrices)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (113, E'search-in-a-2d-matrix', E'Search in a 2D Matrix', E'Medium', 15, E'Matrices', E'Given an R x C matrix sorted in row-major order and a target integer T, determine if T exists in the matrix.', E'First line: R C T.\nNext R lines: C space-separated integers each.', E'Print true if T is present, otherwise print false.', E'1 <= R, C <= 500', E'3 4 3\n1 3 5 7\n10 11 16 20\n23 30 34 60', E'true', E'3 appears in row 0, column 1.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 4 3\n1 3 5 7\n10 11 16 20\n23 30 34 60\n', E'true'),
    (2, E'3 4 13\n1 3 5 7\n10 11 16 20\n23 30 34 60\n', E'false'),
    (3, E'1 1 5\n5\n', E'true'),
    (4, E'1 1 4\n5\n', E'false'),
    (5, E'2 2 4\n1 2\n3 4\n', E'true'),
    (6, E'2 3 0\n1 2 3\n4 5 6\n', E'false')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'search-in-a-2d-matrix';

-- Q114: Search in 2D matrix - II (Matrices)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (114, E'search-in-2d-matrix-ii', E'Search in 2D matrix - II', E'Medium', 15, E'Matrices', E'Given an R x C matrix where every row is sorted left-to-right and every column is sorted top-to-bottom, check whether target T exists in the matrix.', E'First line: R C T.\nNext R lines: C space-separated integers each.', E'Print true if T is found, otherwise print false.', E'1 <= R, C <= 500', E'4 4 5\n1 4 7 11\n2 5 8 12\n3 6 9 16\n10 13 14 17', E'true', E'Start at top-right staircase search to locate 5.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 4 5\n1 4 7 11\n2 5 8 12\n3 6 9 16\n10 13 14 17\n', E'true'),
    (2, E'4 4 20\n1 4 7 11\n2 5 8 12\n3 6 9 16\n10 13 14 17\n', E'false'),
    (3, E'2 2 3\n1 4\n2 5\n', E'false'),
    (4, E'1 4 4\n1 2 3 4\n', E'true'),
    (5, E'3 1 2\n1\n2\n3\n', E'true'),
    (6, E'2 3 6\n1 3 5\n2 4 6\n', E'true')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'search-in-2d-matrix-ii';

-- Q115: Count Square Submatrices with All Ones (Matrices)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (115, E'count-square-submatrices-with-all-one', E'Count Square Submatrices with All Ones', E'Hard', 25, E'Matrices', E'Given an R x C binary matrix of 0s and 1s, count how many square submatrices consist entirely of 1s.', E'First line: R and C.\nNext R lines: C binary integers each.', E'Print the total count of all-ones squares.', E'1 <= R, C <= 300', E'3 4\n0 1 1 1\n1 1 1 1\n0 1 1 1', E'15', E'10 (1×1) + 4 (2×2) + 1 (3×3) = 15 squares.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 4\n0 1 1 1\n1 1 1 1\n0 1 1 1\n', E'15'),
    (2, E'3 3\n1 0 1\n1 1 0\n1 1 0\n', E'7'),
    (3, E'2 2\n1 1\n1 1\n', E'5'),
    (4, E'2 2\n0 0\n0 0\n', E'0'),
    (5, E'1 1\n1\n', E'1'),
    (6, E'3 3\n1 1 1\n1 1 1\n1 1 1\n', E'14')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-square-submatrices-with-all-one';

-- Q116: Library Late Fee Calculator (Scenario-based Implementation)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (116, E'library-late-fee-calculator', E'Library Late Fee Calculator', E'Easy', 10, E'Scenario-based Implementation', E'Calculate a library fine from actual return date (D1 M1 Y1) and due date (D2 M2 Y2): 0 if returned on or before due date; 15 × days late if same month & year; 500 × months late if same year; 10000 fixed fine if returned in a later year.', E'First line: D1 M1 Y1 (returned date).\nSecond line: D2 M2 Y2 (due date).', E'Print the integer fine.', E'1 <= D <= 31, 1 <= M <= 12, 1900 <= Y <= 3000', E'9 6 2025\n6 6 2025', E'45', E'3 days late in the same month: 3 × 15 = 45.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'9 6 2025\n6 6 2025\n', E'45'),
    (2, E'6 6 2025\n9 6 2025\n', E'0'),
    (3, E'9 8 2025\n6 6 2025\n', E'1000'),
    (4, E'1 1 2026\n31 12 2025\n', E'10000'),
    (5, E'10 5 2025\n10 5 2025\n', E'0'),
    (6, E'15 12 2025\n1 1 2025\n', E'5500')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'library-late-fee-calculator';

-- Q117: Perform String Shifts (Scenario-based Implementation)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (117, E'perform-string-shifts', E'Perform String Shifts', E'Easy', 10, E'Scenario-based Implementation', E'Given string S and K shift operations `(direction amount)` where direction 0 = left shift and 1 = right shift, print the final string after applying all shifts.', E'First line: string S.\nSecond line: integer K.\nNext K lines: `dir amount`.', E'Print the resulting shifted string.', E'1 <= |S| <= 10^5\n1 <= K <= 10^5', E'abc\n2\n0 1\n1 2', E'cab', E'Net shift is +1 (right by 1): ''cab''.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'abc\n2\n0 1\n1 2\n', E'cab'),
    (2, E'abcdefg\n4\n1 1\n1 1\n0 2\n1 3\n', E'efgabcd'),
    (3, E'hello\n1\n0 5\n', E'hello'),
    (4, E'xyz\n2\n0 1\n0 1\n', E'zxy'),
    (5, E'tcs\n3\n1 2\n0 1\n1 2\n', E'tcs'),
    (6, E'a\n1\n1 100\n', E'a')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'perform-string-shifts';

-- Q118: Convert Number Words to Digits (Scenario-based Implementation)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (118, E'convert-number-words-to-digits', E'Convert Number Words to Digits', E'Medium', 15, E'Scenario-based Implementation', E'Convert spoken digit words (zero..nine) with modifiers ''double'' and ''triple'' into their exact digit string.', E'A single line of space-separated lowercase words.', E'Print the concatenated digit string.', E'1 <= word count <= 1000', E'double two three triple zero one', E'2230001', E'double two -> 22, three -> 3, triple zero -> 000, one -> 1.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'double two three triple zero one\n', E'2230001'),
    (2, E'nine eight seven\n', E'987'),
    (3, E'triple nine\n', E'999'),
    (4, E'zero double one\n', E'011'),
    (5, E'four five double six\n', E'4566'),
    (6, E'one two three four five\n', E'12345')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'convert-number-words-to-digits';

-- Q119: Maximum Nesting Depth of the Parentheses (Parentheses and Monotonic Stacks)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (119, E'maximum-nesting-depth-of-the-parentheses', E'Maximum Nesting Depth of the Parentheses', E'Medium', 15, E'Parentheses and Monotonic Stacks', E'Given a valid parentheses expression S (may contain digits/operators), compute the maximum nesting depth of parentheses.', E'A single line string S.', E'Print the maximum nesting depth.', E'1 <= |S| <= 10^5', E'(1+(2*3)+((8)/4))+1', E'3', E'The innermost ((8)/4) reaches depth 3.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'(1+(2*3)+((8)/4))+1\n', E'3'),
    (2, E'(1)+((2))+(((3)))\n', E'3'),
    (3, E'1+2*3\n', E'0'),
    (4, E'()\n', E'1'),
    (5, E'(((())))\n', E'4'),
    (6, E'()()()\n', E'1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'maximum-nesting-depth-of-the-parentheses';

-- Q120: Remove Outermost Parentheses (Parentheses and Monotonic Stacks)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (120, E'remove-outermost-parentheses', E'Remove Outermost Parentheses', E'Medium', 15, E'Parentheses and Monotonic Stacks', E'Decompose a valid parentheses string into primitive balanced substrings, remove the outermost ''('' and '')'' of each primitive, and concatenate the rest.', E'A single valid parentheses string S.', E'Print the resulting string.', E'2 <= |S| <= 10^5', E'(()())(())', E'()()()', E'Primitives ''(()())'' -> ''()()'' and ''(())'' -> ''()''.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'(()())(())\n', E'()()()'),
    (2, E'(()())(())(()(()))\n', E'()()()()(())'),
    (3, E'()()\n', E''),
    (4, E'((()))\n', E'(())'),
    (5, E'(())((()))\n', E'()(())'),
    (6, E'()(())()\n', E'()')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'remove-outermost-parentheses';

-- Q121: Balanced Parentheses (Parentheses and Monotonic Stacks)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (121, E'balanced-paranthesis', E'Balanced Parentheses', E'Medium', 15, E'Parentheses and Monotonic Stacks', E'Given a string containing bracket characters ''('', '')'', ''{'', ''}'', ''['', '']'', check if every opening bracket is matched and properly nested.', E'A single string S.', E'Print true if balanced, otherwise print false.', E'1 <= |S| <= 10^5', E'({[]})', E'true', E'Every opener closes in LIFO order.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'({[]})\n', E'true'),
    (2, E'([)]\n', E'false'),
    (3, E'(((\n', E'false'),
    (4, E'{[()()]}\n', E'true'),
    (5, E'()[]{}\n', E'true'),
    (6, E']{}[\n', E'false')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'balanced-paranthesis';

-- Q122: Next Greater Element (Parentheses and Monotonic Stacks)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (122, E'next-greater-element', E'Next Greater Element', E'Medium', 15, E'Parentheses and Monotonic Stacks', E'For each element in an array of N integers, find the first strictly greater element to its right. Print -1 if no greater element exists.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print N space-separated next greater elements.', E'1 <= N <= 10^5', E'4\n4 5 2 25', E'5 25 25 -1', E'Next greater for [4, 5, 2, 25] is [5, 25, 25, -1].', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4\n4 5 2 25\n', E'5 25 25 -1'),
    (2, E'4\n13 7 6 12\n', E'-1 12 12 -1'),
    (3, E'5\n5 4 3 2 1\n', E'-1 -1 -1 -1 -1'),
    (4, E'5\n1 2 3 4 5\n', E'2 3 4 5 -1'),
    (5, E'1\n10\n', E'-1'),
    (6, E'6\n2 1 2 4 3 1\n', E'4 2 4 -1 -1 -1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'next-greater-element';

-- Q123: Remove K Digits (Parentheses and Monotonic Stacks)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (123, E'remove-k-digits', E'Remove K Digits', E'Medium', 15, E'Parentheses and Monotonic Stacks', E'Given a non-negative integer string NUM and integer K, remove exactly K digits to produce the smallest possible non-negative integer (strip leading zeros).', E'First line: numeric string NUM.\nSecond line: integer K.', E'Print the smallest resulting integer (print 0 if empty).', E'1 <= K <= |NUM| <= 10^5', E'1432219\n3', E'1219', E'Removing 4, 3, and 2 gives 1219.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'1432219\n3\n', E'1219'),
    (2, E'10200\n1\n', E'200'),
    (3, E'10\n2\n', E'0'),
    (4, E'9\n1\n', E'0'),
    (5, E'112\n1\n', E'11'),
    (6, E'12345\n2\n', E'123')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'remove-k-digits';

-- Q124: N meetings in one room (Greedy selection, Intervals and Heaps)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (124, E'n-meetings-in-one-room', E'N meetings in one room', E'Medium', 15, E'Greedy selection, Intervals and Heaps', E'Given N meetings with start and end times, find the maximum number of meetings that can be scheduled in one room (a meeting may start only strictly after the previous meeting ends).', E'First line: integer N.\nNext N lines: `start end`.', E'Print the maximum count of non-overlapping meetings.', E'1 <= N <= 10^5', E'6\n1 2\n3 4\n0 6\n5 7\n8 9\n5 9', E'4', E'Meetings (1,2), (3,4), (5,7), (8,9) can all fit.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n1 2\n3 4\n0 6\n5 7\n8 9\n5 9\n', E'4'),
    (2, E'3\n10 20\n12 25\n20 30\n', E'1'),
    (3, E'1\n5 10\n', E'1'),
    (4, E'4\n1 3\n2 4\n3 5\n4 6\n', E'2'),
    (5, E'3\n1 100\n2 3\n4 5\n', E'2'),
    (6, E'5\n1 2\n2 3\n3 4\n4 5\n5 6\n', E'3')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'n-meetings-in-one-room';

-- Q125: Merge Overlapping Subintervals (Greedy selection, Intervals and Heaps)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (125, E'merge-overlapping-subintervals', E'Merge Overlapping Subintervals', E'Medium', 15, E'Greedy selection, Intervals and Heaps', E'Given N closed intervals [start, end], merge all overlapping intervals and print the disjoint intervals sorted by start time.', E'First line: integer N.\nNext N lines: `start end`.', E'Print each merged interval `start end` on a new line.', E'1 <= N <= 10^5', E'4\n1 3\n2 6\n8 10\n15 18', E'1 6\n8 10\n15 18', E'[1,3] and [2,6] merge into [1,6].', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4\n1 3\n2 6\n8 10\n15 18\n', E'1 6\n8 10\n15 18'),
    (2, E'2\n1 4\n4 5\n', E'1 5'),
    (3, E'1\n5 10\n', E'5 10'),
    (4, E'4\n1 10\n2 3\n4 5\n6 7\n', E'1 10'),
    (5, E'3\n5 7\n1 3\n2 6\n', E'1 7'),
    (6, E'3\n1 2\n4 5\n7 8\n', E'1 2\n4 5\n7 8')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'merge-overlapping-subintervals';

-- Q126: Minimum number of platforms required for a railway (Greedy selection, Intervals and Heaps)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (126, E'minimum-number-of-platforms-required-for-a-railway', E'Minimum number of platforms required for a railway', E'Medium', 15, E'Greedy selection, Intervals and Heaps', E'Given arrival and departure times (in HHMM integer format) of N trains, compute the minimum number of railway platforms needed so no train waits.', E'First line: integer N.\nSecond line: N arrival times.\nThird line: N departure times.', E'Print the minimum number of platforms.', E'1 <= N <= 10^5', E'6\n900 940 950 1100 1500 1800\n910 1200 1120 1130 1900 2000', E'3', E'At 11:00 three trains overlap, needing 3 platforms.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6\n900 940 950 1100 1500 1800\n910 1200 1120 1130 1900 2000\n', E'3'),
    (2, E'3\n900 1100 1235\n1000 1200 1240\n', E'1'),
    (3, E'1\n1000\n1100\n', E'1'),
    (4, E'3\n900 900 900\n1000 1000 1000\n', E'3'),
    (5, E'4\n100 200 300 400\n500 500 500 500\n', E'4'),
    (6, E'4\n900 1000 1100 1200\n1000 1100 1200 1300\n', E'2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'minimum-number-of-platforms-required-for-a-railway';

-- Q127: Jump Game - I (Greedy selection, Intervals and Heaps)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (127, E'jump-game---i', E'Jump Game - I', E'Medium', 15, E'Greedy selection, Intervals and Heaps', E'Given an array of N non-negative integers where Arr[i] is the maximum jump length from index i, check if you can reach the last index starting from index 0.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print true if reachable, otherwise print false.', E'1 <= N <= 10^5', E'5\n2 3 1 1 4', E'true', E'0 -> 1 -> 4 reaches the last index.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n2 3 1 1 4\n', E'true'),
    (2, E'5\n3 2 1 0 4\n', E'false'),
    (3, E'1\n0\n', E'true'),
    (4, E'4\n2 0 0 1\n', E'false'),
    (5, E'4\n1 1 1 0\n', E'true'),
    (6, E'6\n1 0 2 0 1 1\n', E'false')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'jump-game---i';

-- Q128: Minimum Cost to Connect Sticks (Greedy selection, Intervals and Heaps)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (128, E'minimum-cost-to-connect-sticks', E'Minimum Cost to Connect Sticks', E'Medium', 15, E'Greedy selection, Intervals and Heaps', E'Given N sticks with positive lengths, connecting two sticks of lengths X and Y costs X + Y. Find the minimum total cost to combine all sticks into one.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the minimum total cost.', E'1 <= N <= 10^5', E'3\n2 4 3', E'14', E'Connect 2+3=5 (cost 5), then 5+4=9 (cost 9); total = 14.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3\n2 4 3\n', E'14'),
    (2, E'4\n1 8 3 5\n', E'30'),
    (3, E'1\n5\n', E'0'),
    (4, E'2\n10 20\n', E'30'),
    (5, E'5\n1 2 3 4 5\n', E'33'),
    (6, E'4\n4 3 2 6\n', E'29')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'minimum-cost-to-connect-sticks';

-- Q129: Climbing stairs (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (129, E'climbing-stairs', E'Climbing stairs', E'Medium', 15, E'Dynamic programming and Backtracking', E'You can climb either 1 or 2 steps at a time. Find the number of distinct ways to reach the top of an N-step staircase.', E'A single integer N.', E'Print the number of ways.', E'1 <= N <= 90', E'5', E'8', E'Ways follow Fibonacci: 1, 2, 3, 5, 8.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5\n', E'8'),
    (2, E'1\n', E'1'),
    (3, E'2\n', E'2'),
    (4, E'3\n', E'3'),
    (5, E'10\n', E'89'),
    (6, E'40\n', E'165580141')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'climbing-stairs';

-- Q130: Maximum sum of non adjacent elements (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (130, E'maximum-sum-of-non-adjacent-elements', E'Maximum sum of non adjacent elements', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given an array of N non-negative integers, find the maximum sum of a subsequence with no two adjacent elements chosen (House Robber).', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the maximum non-adjacent sum.', E'1 <= N <= 10^5', E'4\n1 2 3 1', E'4', E'Choose 1 + 3 = 4.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4\n1 2 3 1\n', E'4'),
    (2, E'5\n2 7 9 3 1\n', E'12'),
    (3, E'1\n10\n', E'10'),
    (4, E'2\n4 9\n', E'9'),
    (5, E'6\n5 5 10 100 10 5\n', E'110'),
    (6, E'4\n0 0 0 0\n', E'0')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'maximum-sum-of-non-adjacent-elements';

-- Q131: Grid unique paths (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (131, E'grid-unique-paths', E'Grid unique paths', E'Medium', 15, E'Dynamic programming and Backtracking', E'A robot starts at the top-left of an M x N grid and may only move down or right. Count the unique paths to the bottom-right corner.', E'Two space-separated integers M and N.', E'Print the number of unique paths.', E'1 <= M, N <= 30', E'3 7', E'28', E'C(3+7-2, 3-1) = C(8, 2) = 28.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 7\n', E'28'),
    (2, E'3 2\n', E'3'),
    (3, E'1 1\n', E'1'),
    (4, E'1 10\n', E'1'),
    (5, E'5 5\n', E'70'),
    (6, E'10 10\n', E'48620')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'grid-unique-paths';

-- Q132: Unique paths II (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (132, E'unique-paths-ii', E'Unique paths II', E'Hard', 25, E'Dynamic programming and Backtracking', E'Given an R x C grid where 0 is open and 1 is an obstacle, count unique paths from top-left to bottom-right moving only right or down.', E'First line: R and C.\nNext R lines: C binary integers each.', E'Print the count of unique paths.', E'1 <= R, C <= 30', E'3 3\n0 0 0\n0 1 0\n0 0 0', E'2', E'Two paths go around the center obstacle.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 3\n0 0 0\n0 1 0\n0 0 0\n', E'2'),
    (2, E'2 2\n0 1\n0 0\n', E'1'),
    (3, E'2 2\n1 0\n0 0\n', E'0'),
    (4, E'2 2\n0 0\n0 1\n', E'0'),
    (5, E'1 1\n0\n', E'1'),
    (6, E'3 4\n0 0 0 0\n0 1 0 0\n0 0 0 0\n', E'4')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'unique-paths-ii';

-- Q133: Subset sum equals to target (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (133, E'subset-sum-equals-to-target', E'Subset sum equals to target', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given N non-negative integers and target sum K, check if there is any subset whose elements sum exactly to K.', E'First line: N and K.\nSecond line: N space-separated integers.', E'Print true if a subset exists, otherwise print false.', E'1 <= N <= 200\n0 <= K <= 10^4', E'4 4\n1 2 3 3', E'true', E'Subset {1, 3} sums to 4.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 4\n1 2 3 3\n', E'true'),
    (2, E'5 9\n3 34 4 12 5\n', E'true'),
    (3, E'3 11\n2 4 6\n', E'false'),
    (4, E'3 0\n5 6 7\n', E'true'),
    (5, E'1 5\n5\n', E'true'),
    (6, E'4 10\n1 2 3 4\n', E'true')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'subset-sum-equals-to-target';

-- Q134: Count subsets with sum K (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (134, E'count-subsets-with-sum-k', E'Count subsets with sum K', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given N positive integers and target sum K, count the number of subsets whose sum equals K.', E'First line: N and K.\nSecond line: N space-separated positive integers.', E'Print the count of subsets.', E'1 <= N <= 50\n1 <= K <= 1000', E'4 3\n1 2 2 3', E'3', E'Subsets {1,2}, {1,2}, and {3} give count 3.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 3\n1 2 2 3\n', E'3'),
    (2, E'3 3\n1 1 1\n', E'1'),
    (3, E'3 10\n1 2 3\n', E'0'),
    (4, E'5 5\n1 2 3 4 5\n', E'3'),
    (5, E'4 4\n1 1 2 2\n', E'3'),
    (6, E'1 1\n1\n', E'1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'count-subsets-with-sum-k';

-- Q135: Minimum coins (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (135, E'minimum-coins', E'Minimum coins', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given N coin denominations (infinite supply) and target amount A, find the minimum number of coins needed to form amount A. Print -1 if impossible.', E'First line: N and A.\nSecond line: N space-separated coin values.', E'Print the minimum coin count, or -1.', E'1 <= N <= 50\n0 <= A <= 10^4', E'3 11\n1 2 5', E'3', E'5 + 5 + 1 = 11 using 3 coins.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 11\n1 2 5\n', E'3'),
    (2, E'1 3\n2\n', E'-1'),
    (3, E'1 0\n1\n', E'0'),
    (4, E'4 7\n1 3 4 5\n', E'2'),
    (5, E'3 6\n1 3 4\n', E'2'),
    (6, E'2 1\n2 5\n', E'-1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'minimum-coins';

-- Q136: Coin change II (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (136, E'coin-change-ii', E'Coin change II', E'Hard', 25, E'Dynamic programming and Backtracking', E'Given N coin denominations (infinite supply) and target amount A, count the number of distinct combinations that sum to A (order does not matter).', E'First line: N and A.\nSecond line: N space-separated coin values.', E'Print the number of combinations.', E'1 <= N <= 50\n0 <= A <= 5000', E'3 5\n1 2 5', E'4', E'4 combinations: {5}, {2,2,1}, {2,1,1,1}, {1,1,1,1,1}.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 5\n1 2 5\n', E'4'),
    (2, E'1 3\n2\n', E'0'),
    (3, E'1 10\n10\n', E'1'),
    (4, E'3 4\n1 2 3\n', E'4'),
    (5, E'2 0\n1 2\n', E'1'),
    (6, E'3 7\n1 2 5\n', E'6')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'coin-change-ii';

-- Q137: Partition equal subset sum (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (137, E'partition-equal-subset-sum', E'Partition equal subset sum', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given N positive integers, check whether the array can be partitioned into two subsets with equal sum.', E'First line: integer N.\nSecond line: N space-separated positive integers.', E'Print true if possible, otherwise print false.', E'1 <= N <= 200', E'4\n1 5 11 5', E'true', E'{1, 5, 5} and {11} both sum to 11.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4\n1 5 11 5\n', E'true'),
    (2, E'4\n1 2 3 5\n', E'false'),
    (3, E'2\n2 2\n', E'true'),
    (4, E'1\n1\n', E'false'),
    (5, E'6\n1 2 3 4 5 5\n', E'true'),
    (6, E'4\n3 3 3 4\n', E'false')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'partition-equal-subset-sum';

-- Q138: 0 and 1 Knapsack (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (138, E'0-and-1-knapsack', E'0 and 1 Knapsack', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given N items with weights W[i] and values V[i], and knapsack capacity C, find the maximum total value achievable where each item can be taken at most once.', E'First line: N and C.\nSecond line: N weights.\nThird line: N values.', E'Print the maximum achievable value.', E'1 <= N <= 500\n0 <= C <= 10^4', E'3 4\n4 5 1\n1 2 3', E'3', E'Only item 3 (weight 1, value 3) fits best within capacity 4.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'3 4\n4 5 1\n1 2 3\n', E'3'),
    (2, E'3 50\n10 20 30\n60 100 120\n', E'220'),
    (3, E'4 7\n1 3 4 5\n1 4 5 7\n', E'9'),
    (4, E'2 0\n1 2\n10 20\n', E'0'),
    (5, E'1 5\n6\n10\n', E'0'),
    (6, E'4 10\n2 3 5 7\n3 4 8 10\n', E'15')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'0-and-1-knapsack';

-- Q139: Longest Increasing Subsequence (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (139, E'longest-increasing-subsequence', E'Longest Increasing Subsequence', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given an array of N integers, find the length of the longest strictly increasing subsequence.', E'First line: integer N.\nSecond line: N space-separated integers.', E'Print the LIS length.', E'1 <= N <= 10^5', E'8\n10 9 2 5 3 7 101 18', E'4', E'[2, 3, 7, 101] has length 4.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'8\n10 9 2 5 3 7 101 18\n', E'4'),
    (2, E'6\n0 1 0 3 2 3\n', E'4'),
    (3, E'5\n7 7 7 7 7\n', E'1'),
    (4, E'5\n5 4 3 2 1\n', E'1'),
    (5, E'1\n42\n', E'1'),
    (6, E'6\n1 2 3 4 5 6\n', E'6')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'longest-increasing-subsequence';

-- Q140: Longest common subsequence (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (140, E'longest-common-subsequence', E'Longest common subsequence', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given two strings S1 and S2, find the length of their Longest Common Subsequence (LCS).', E'First line: string S1.\nSecond line: string S2.', E'Print the length of the LCS.', E'1 <= |S1|, |S2| <= 2000', E'abcde\nace', E'3', E'''ace'' has length 3.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'abcde\nace\n', E'3'),
    (2, E'abc\nabc\n', E'3'),
    (3, E'abc\ndef\n', E'0'),
    (4, E'aggtab\ngxtxayb\n', E'4'),
    (5, E'a\nb\n', E'0'),
    (6, E'abcdef\nfecba\n', E'1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'longest-common-subsequence';

-- Q141: Longest palindromic subsequence (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (141, E'longest-palindromic-subsequence', E'Longest palindromic subsequence', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given a string S, find the length of the longest subsequence of S that reads the same forward and backward.', E'A single string S.', E'Print the length of the longest palindromic subsequence.', E'1 <= |S| <= 2000', E'bbbab', E'4', E'''bbbb'' has length 4.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'bbbab\n', E'4'),
    (2, E'cbbd\n', E'2'),
    (3, E'a\n', E'1'),
    (4, E'agbdba\n', E'5'),
    (5, E'abcdef\n', E'1'),
    (6, E'racecar\n', E'7')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'longest-palindromic-subsequence';

-- Q142: Permutations of a String (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (142, E'permutations-of-a-string', E'Permutations of a String', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given a string S, print all unique permutations of its characters in strictly lexicographical order.', E'A single string S (length <= 7).', E'Print each unique permutation on a new line.', E'1 <= |S| <= 7', E'abc', E'abc\nacb\nbac\nbca\ncab\ncba', E'6 sorted unique permutations of ''abc''.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'abc\n', E'abc\nacb\nbac\nbca\ncab\ncba'),
    (2, E'aab\n', E'aab\naba\nbaa'),
    (3, E'a\n', E'a'),
    (4, E'ba\n', E'ab\nba'),
    (5, E'aba\n', E'aab\naba\nbaa'),
    (6, E'xyz\n', E'xyz\nxzy\nyxz\nyzx\nzxy\nzyx')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'permutations-of-a-string';

-- Q143: Combination Sum (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (143, E'combination-sum', E'Combination Sum', E'Medium', 15, E'Dynamic programming and Backtracking', E'Given N distinct positive candidate integers and target T, find all unique combinations summing to T (candidates may be reused unlimited times). Print each combination sorted ascending, lines in lexicographical order, or NONE.', E'First line: N and T.\nSecond line: N distinct positive integers.', E'Print each combination on its own line, or NONE.', E'1 <= N <= 15\n1 <= T <= 30', E'4 7\n2 3 6 7', E'2 2 3\n7', E'Combinations summing to 7 are [2, 2, 3] and [7].', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 7\n2 3 6 7\n', E'2 2 3\n7'),
    (2, E'3 8\n2 3 5\n', E'2 2 2 2\n2 3 3\n3 5'),
    (3, E'1 1\n2\n', E'NONE'),
    (4, E'2 4\n2 4\n', E'2 2\n4'),
    (5, E'3 6\n1 2 3\n', E'1 1 1 1 1 1\n1 1 1 1 2\n1 1 1 3\n1 1 2 2\n1 2 3\n2 2 2\n3 3'),
    (6, E'2 5\n3 4\n', E'NONE')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'combination-sum';

-- Q144: Palindrome partitioning (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (144, E'palindrome-partitioning', E'Palindrome partitioning', E'Hard', 25, E'Dynamic programming and Backtracking', E'Given a string S, list all ways to partition S so that every substring in the partition is a palindrome. Print each partition on a line with space-separated substrings (lexicographical split order).', E'A single string S (length <= 12).', E'Print each palindromic partition on its own line.', E'1 <= |S| <= 12', E'aab', E'a a b\naa b', E'Two partitions: ''a a b'' and ''aa b''.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'aab\n', E'a a b\naa b'),
    (2, E'a\n', E'a'),
    (3, E'aba\n', E'a b a\naba'),
    (4, E'aaa\n', E'a a a\na aa\naa a\naaa'),
    (5, E'ab\n', E'a b'),
    (6, E'aabb\n', E'a a b b\na a bb\naa b b\naa bb')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'palindrome-partitioning';

-- Q145: Rat in a Maze (Dynamic programming and Backtracking)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (145, E'rat-in-a-maze', E'Rat in a Maze', E'Hard', 25, E'Dynamic programming and Backtracking', E'A rat starts at (0, 0) in an N x N binary maze (1 = open, 0 = blocked) and must reach (N-1, N-1) moving U/D/L/R without revisiting cells. Print all valid path strings in sorted alphabetical order, or NONE.', E'First line: integer N.\nNext N lines: N binary integers each.', E'Print each path string on a new line (sorted), or NONE.', E'1 <= N <= 6', E'4\n1 0 0 0\n1 1 0 1\n1 1 0 0\n0 1 1 1', E'DDRDRR\nDRDDRR', E'Paths are DDRDRR and DRDDRR.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4\n1 0 0 0\n1 1 0 1\n1 1 0 0\n0 1 1 1\n', E'DDRDRR\nDRDDRR'),
    (2, E'2\n1 0\n1 0\n', E'NONE'),
    (3, E'2\n1 1\n1 1\n', E'DR\nRD'),
    (4, E'2\n0 1\n1 1\n', E'NONE'),
    (5, E'3\n1 1 0\n0 1 0\n0 1 1\n', E'RDDR'),
    (6, E'2\n1 1\n0 1\n', E'RD')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'rat-in-a-maze';

-- Q146: Connected Components (Graph and Grid traversal)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (146, E'connected-components', E'Connected Components', E'Medium', 15, E'Graph and Grid traversal', E'Given an undirected graph with V vertices (0..V-1) and E edges, count the total number of connected components.', E'First line: V and E.\nNext E lines: `u v`.', E'Print the number of connected components.', E'1 <= V <= 10^5\n0 <= E <= 2 * 10^5', E'5 3\n0 1\n1 2\n3 4', E'2', E'Components are {0,1,2} and {3,4}.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'5 3\n0 1\n1 2\n3 4\n', E'2'),
    (2, E'4 0\n', E'4'),
    (3, E'4 3\n0 1\n1 2\n2 3\n', E'1'),
    (4, E'1 0\n', E'1'),
    (5, E'6 4\n0 1\n2 3\n4 5\n1 2\n', E'2'),
    (6, E'5 2\n0 4\n1 3\n', E'3')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'connected-components';

-- Q147: Shortest path in undirected graph with unit weights (Graph and Grid traversal)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (147, E'shortest-path-in-undirected-graph-with-unit-weights', E'Shortest path in undirected graph with unit weights', E'Medium', 15, E'Graph and Grid traversal', E'Given an undirected unweighted graph with V vertices (0..V-1), E edges, and source vertex S, print the shortest distance from S to every vertex (-1 if unreachable).', E'First line: V E S.\nNext E lines: `u v`.', E'Print V space-separated distances from S.', E'1 <= V <= 10^5\n0 <= E <= 2 * 10^5', E'6 6 0\n0 1\n0 2\n1 3\n2 3\n3 4\n4 5', E'0 1 1 2 3 4', E'BFS from vertex 0 gives distances 0 1 1 2 3 4.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6 6 0\n0 1\n0 2\n1 3\n2 3\n3 4\n4 5\n', E'0 1 1 2 3 4'),
    (2, E'4 1 0\n1 2\n', E'0 -1 -1 -1'),
    (3, E'1 0 0\n', E'0'),
    (4, E'5 4 2\n0 1\n1 2\n2 3\n3 4\n', E'2 1 0 1 2'),
    (5, E'4 2 0\n0 1\n2 3\n', E'0 1 -1 -1'),
    (6, E'5 5 0\n0 1\n0 2\n0 3\n1 4\n3 4\n', E'0 1 1 1 2')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'shortest-path-in-undirected-graph-with-unit-weights';

-- Q148: Number of islands (Graph and Grid traversal)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (148, E'number-of-islands', E'Number of islands', E'Medium', 15, E'Graph and Grid traversal', E'Given an R x C grid of 1s (land) and 0s (water), count the number of islands formed by 4-directionally connected land cells.', E'First line: R and C.\nNext R lines: C binary integers each.', E'Print the number of islands.', E'1 <= R, C <= 500', E'4 5\n1 1 0 0 0\n1 1 0 0 0\n0 0 1 0 0\n0 0 0 1 1', E'3', E'Three distinct 4-connected land components.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 5\n1 1 0 0 0\n1 1 0 0 0\n0 0 1 0 0\n0 0 0 1 1\n', E'3'),
    (2, E'3 3\n0 0 0\n0 0 0\n0 0 0\n', E'0'),
    (3, E'2 2\n1 1\n1 1\n', E'1'),
    (4, E'3 3\n1 0 1\n0 1 0\n1 0 1\n', E'5'),
    (5, E'1 5\n1 0 1 0 1\n', E'3'),
    (6, E'1 1\n1\n', E'1')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'number-of-islands';

-- Q149: Shortest Distance in a Binary Maze (Graph and Grid traversal)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (149, E'shortest-path-with-minimum-effort', E'Shortest Distance in a Binary Maze', E'Medium', 15, E'Graph and Grid traversal', E'Given an R x C binary maze (1 = open path, 0 = wall), source cell (sr, sc), and destination cell (dr, dc), find the shortest distance using 4-directional moves. Print -1 if unreachable.', E'First line: R C.\nSecond line: sr sc dr dc.\nNext R lines: C binary integers each.', E'Print the shortest path length, or -1.', E'1 <= R, C <= 500', E'4 4\n0 0 3 3\n1 1 1 1\n1 0 0 1\n1 1 1 1\n0 0 0 1', E'6', E'Shortest path from (0,0) to (3,3) takes 6 steps.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'4 4\n0 0 3 3\n1 1 1 1\n1 0 0 1\n1 1 1 1\n0 0 0 1\n', E'6'),
    (2, E'2 2\n0 0 1 1\n1 0\n0 1\n', E'-1'),
    (3, E'2 2\n0 0 0 0\n1 1\n1 1\n', E'0'),
    (4, E'3 3\n0 0 2 2\n1 1 0\n0 1 1\n0 0 1\n', E'4'),
    (5, E'2 2\n0 0 1 1\n0 1\n1 1\n', E'-1'),
    (6, E'1 4\n0 0 0 3\n1 1 1 1\n', E'3')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'shortest-path-with-minimum-effort';

-- Q150: Shortest path in DAG (Graph and Grid traversal)
INSERT INTO questions (question_number, slug, title, difficulty, marks, topic, problem_statement, input_format, output_format, constraints_text, sample_input, sample_output, sample_explanation, time_limit_ms, memory_limit_kb, comparison_mode) VALUES (150, E'shortest-path-in-dag', E'Shortest path in DAG', E'Medium', 15, E'Graph and Grid traversal', E'Given a weighted Directed Acyclic Graph (DAG) with V vertices (0..V-1), E directed weighted edges `(u v w)`, and source vertex S, compute the shortest distance from S to every vertex (-1 if unreachable).', E'First line: V E S.\nNext E lines: `u v w`.', E'Print V space-separated shortest distances from S.', E'1 <= V <= 10^5\n0 <= E <= 2 * 10^5', E'6 7 0\n0 1 2\n0 4 1\n1 2 3\n4 2 2\n4 5 4\n2 3 6\n5 3 1', E'0 2 3 6 1 5', E'Topological relaxation from 0 gives 0 2 3 6 1 5.', 2000, 262144, 'TRIM_TRAILING');
INSERT INTO hidden_test_cases (question_id, case_number, stdin_data, expected_output)
SELECT id, v.case_number, v.stdin_data, v.expected_output
FROM questions, (VALUES
    (1, E'6 7 0\n0 1 2\n0 4 1\n1 2 3\n4 2 2\n4 5 4\n2 3 6\n5 3 1\n', E'0 2 3 6 1 5'),
    (2, E'4 2 0\n0 1 5\n2 3 2\n', E'0 5 -1 -1'),
    (3, E'3 3 0\n0 1 10\n0 2 2\n2 1 3\n', E'0 5 2'),
    (4, E'1 0 0\n', E'0'),
    (5, E'4 3 1\n0 1 1\n1 2 2\n2 3 3\n', E'-1 0 2 5'),
    (6, E'3 2 0\n0 1 4\n1 2 6\n', E'0 4 10')
) AS v(case_number, stdin_data, expected_output)
WHERE slug = E'shortest-path-in-dag';
