package com.tcsnqt.compiler.execution;

public final class OutputComparator {
    private OutputComparator() {}

    public static boolean matches(String actual, String expected, String comparisonMode) {
        String safeActual = actual == null ? "" : actual;
        String safeExpected = expected == null ? "" : expected;
        if ("EXACT".equalsIgnoreCase(comparisonMode)) {
            return safeActual.equals(safeExpected);
        }
        return normalizeTrimTrailing(safeActual).equals(normalizeTrimTrailing(safeExpected));
    }

    public static String normalizeTrimTrailing(String raw) {
        String unified = raw.replace("\r\n", "\n").replace("\r", "\n");
        String[] lines = unified.split("\n", -1);
        int end = lines.length;
        for (int i = 0; i < lines.length; i++) {
            lines[i] = stripTrailingSpaces(lines[i]);
        }
        while (end > 0 && lines[end - 1].isEmpty()) {
            end--;
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < end; i++) {
            if (i > 0) sb.append('\n');
            sb.append(lines[i]);
        }
        return sb.toString();
    }

    private static String stripTrailingSpaces(String line) {
        int end = line.length();
        while (end > 0) {
            char c = line.charAt(end - 1);
            if (c == ' ' || c == '\t') {
                end--;
            } else {
                break;
            }
        }
        return line.substring(0, end);
    }

    public static String mapJudge0StatusToVerdict(int statusId, String stderr, String languageKey) {
        if (statusId == 3) return "Accepted";
        if (statusId == 4) return "Wrong Answer";
        if (statusId == 5) return "Time Limit Exceeded";
        if (statusId == 6) return "Compilation Error";
        if (statusId == 14) return "Memory Limit Exceeded";
        if (stderr != null) {
            if ("java".equals(languageKey) && stderr.contains("OutOfMemoryError")) {
                return "Memory Limit Exceeded";
            }
            if ("python".equals(languageKey) && stderr.contains("MemoryError")) {
                return "Memory Limit Exceeded";
            }
            if ("cpp".equals(languageKey) && stderr.contains("std::bad_alloc")) {
                return "Memory Limit Exceeded";
            }
        }
        return "Runtime Error";
    }
}
