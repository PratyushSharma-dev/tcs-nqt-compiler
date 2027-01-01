package com.tcsnqt.compiler.execution;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class OutputComparatorTest {

    @Test
    void trimTrailingNormalizesLineEndingsAndTrailingSpaces() {
        assertTrue(OutputComparator.matches("30 \r\n\n", "30", "TRIM_TRAILING"));
        assertTrue(OutputComparator.matches("4 5 1 9 5 0 0 0  \n", "4 5 1 9 5 0 0 0", "TRIM_TRAILING"));
        assertFalse(OutputComparator.matches("31", "30", "TRIM_TRAILING"));
        assertFalse(OutputComparator.matches(" 30", "30", "TRIM_TRAILING"));
    }

    @Test
    void exactModeRequiresByteForByteMatch() {
        assertTrue(OutputComparator.matches("30\n", "30\n", "EXACT"));
        assertFalse(OutputComparator.matches("30\r\n", "30\n", "EXACT"));
        assertFalse(OutputComparator.matches("30 ", "30", "EXACT"));
    }

    @Test
    void mapsJudge0StatusesAndOomCorrectly() {
        assertEquals("Accepted", OutputComparator.mapJudge0StatusToVerdict(3, "", "java"));
        assertEquals("Wrong Answer", OutputComparator.mapJudge0StatusToVerdict(4, "", "python"));
        assertEquals("Time Limit Exceeded", OutputComparator.mapJudge0StatusToVerdict(5, "", "cpp"));
        assertEquals("Compilation Error", OutputComparator.mapJudge0StatusToVerdict(6, "", "java"));
        assertEquals("Memory Limit Exceeded", OutputComparator.mapJudge0StatusToVerdict(14, "", "python"));
        assertEquals("Memory Limit Exceeded", OutputComparator.mapJudge0StatusToVerdict(11, "Exception in thread \"main\" java.lang.OutOfMemoryError: Java heap space", "java"));
        assertEquals("Runtime Error", OutputComparator.mapJudge0StatusToVerdict(11, "ZeroDivisionError", "python"));
    }
}
