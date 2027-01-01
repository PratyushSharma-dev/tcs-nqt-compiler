"""Comprehensive verification tests for the isolated execution engine."""

from __future__ import annotations

import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from runner import evaluate_batch, execute_single
from sandbox import IS_MACOS, SANDBOX_EXEC_PATH


JAVA_SUM = """
import java.util.*;

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        long a = sc.nextLong();
        long b = sc.nextLong();
        System.out.println(a + b);
    }
}
"""

PY_SUM = """
a = int(input())
b = int(input())
print(a + b)
"""

CPP_SUM = """
#include <bits/stdc++.h>
using namespace std;

int main() {
    long long a, b;
    cin >> a >> b;
    cout << (a + b) << endl;
    return 0;
}
"""


class TestExecutionEngine(unittest.TestCase):
    def test_java_custom_input(self):
        r = execute_single(JAVA_SUM, language_key="java", stdin_data="10\n20\n")
        self.assertEqual(r.verdict, "Accepted", r.to_judge0_dict())
        self.assertEqual(r.stdout.strip(), "30")

    def test_python_custom_input(self):
        r = execute_single(PY_SUM, language_key="python", stdin_data="10\n20\n")
        self.assertEqual(r.verdict, "Accepted", r.to_judge0_dict())
        self.assertEqual(r.stdout.strip(), "30")

    def test_cpp_bits_stdc_custom_input(self):
        r = execute_single(CPP_SUM, language_key="cpp", stdin_data="10\n20\n")
        self.assertEqual(r.verdict, "Accepted", r.to_judge0_dict())
        self.assertEqual(r.stdout.strip(), "30")

    def test_exact_whitespace_stdin_preserved(self):
        code = "import sys\nprint(repr(sys.stdin.read()))"
        raw = "  hello\tworld  \nline2\t \n"
        r = execute_single(code, language_key="python", stdin_data=raw)
        self.assertEqual(r.verdict, "Accepted", r.to_judge0_dict())
        self.assertEqual(r.stdout.strip(), repr(raw))

    def test_compilation_errors(self):
        rj = execute_single("public class Main { broken }", language_key="java")
        self.assertEqual(rj.verdict, "Compilation Error")
        self.assertTrue(len(rj.compile_output) > 0)

        rp = execute_single("def broken(:\n  pass", language_key="python")
        self.assertEqual(rp.verdict, "Compilation Error")
        self.assertTrue("SyntaxError" in rp.compile_output)

        rc = execute_single("int main() { missing_semicolon }", language_key="cpp")
        self.assertEqual(rc.verdict, "Compilation Error")
        self.assertTrue(len(rc.compile_output) > 0)

    def test_runtime_error(self):
        rp = execute_single("print(1 // 0)", language_key="python")
        self.assertEqual(rp.verdict, "Runtime Error")
        self.assertIn("ZeroDivisionError", rp.stderr)

        rj = execute_single("public class Main { public static void main(String[] a) { int x = 1/0; } }", language_key="java")
        self.assertEqual(rj.verdict, "Runtime Error")
        self.assertIn("ArithmeticException", rj.stderr)

    def test_time_limit_exceeded(self):
        r = execute_single("while True: pass", language_key="python", cpu_time_limit_sec=1.0, wall_time_limit_sec=2.5)
        self.assertEqual(r.verdict, "Time Limit Exceeded", r.to_judge0_dict())

    def test_memory_limit_exceeded(self):
        code = "x = bytearray(200 * 1024 * 1024)\nprint(len(x))"
        r = execute_single(code, language_key="python", memory_limit_kb=64 * 1024)
        self.assertEqual(r.verdict, "Memory Limit Exceeded", r.to_judge0_dict())

    def test_batch_eval_compile_once_and_hide_io(self):
        cases = [
            {"case_number": 1, "stdin": "10\n20\n", "expected_output": "30"},
            {"case_number": 2, "stdin": "-5\n12\n", "expected_output": "7"},
            {"case_number": 3, "stdin": "1000000000\n1000000000\n", "expected_output": "2000000000"},
        ]
        res = evaluate_batch(JAVA_SUM, cases, language_key="java")
        self.assertEqual(res["verdict"], "Accepted", res)
        self.assertEqual(res["passed_count"], 3)
        self.assertEqual(res["total_count"], 3)
        self.assertTrue(res["reused_compilation"])
        for row in res["results"]:
            self.assertNotIn("stdin", row)
            self.assertNotIn("expected_output", row)

    def test_batch_eval_wrong_answer(self):
        cases = [
            {"case_number": 1, "stdin": "10\n20\n", "expected_output": "30"},
            {"case_number": 2, "stdin": "2\n3\n", "expected_output": "5"},
        ]
        res = evaluate_batch("print(30)", cases, language_key="python")
        self.assertEqual(res["verdict"], "Wrong Answer")
        self.assertEqual(res["passed_count"], 1)
        self.assertEqual(res["total_count"], 2)

    @unittest.skipUnless(IS_MACOS and SANDBOX_EXEC_PATH and os.environ.get("RUNNER_DISABLE_SEATBELT") != "true", "Requires Seatbelt")
    def test_sandbox_blocks_network_and_host_files(self):
        net_code = """
import socket
s = socket.socket()
try:
    s.connect(("127.0.0.1", 5433))
    print("LEAKED")
except OSError as e:
    print("BLOCKED", e.errno)
"""
        rn = execute_single(net_code, language_key="python")
        self.assertEqual(rn.verdict, "Accepted", rn.to_judge0_dict())
        self.assertIn("BLOCKED", rn.stdout)
        self.assertNotIn("LEAKED", rn.stdout)

        fs_code = """
try:
    open("/Users/gauravsharma/Documents/tcs-nqt-compiler/.gitignore", "r").read()
    print("LEAKED")
except OSError as e:
    print("BLOCKED", e.errno)
"""
        rf = execute_single(fs_code, language_key="python")
        self.assertEqual(rf.verdict, "Accepted", rf.to_judge0_dict())
        self.assertIn("BLOCKED", rf.stdout)
        self.assertNotIn("LEAKED", rf.stdout)


if __name__ == "__main__":
    unittest.main(verbosity=2)
