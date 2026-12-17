package org.apache.tools.ant.util;

/* JADX INFO: loaded from: classes2.dex */
public class Native2AsciiUtils {
    private static final int MAX_ASCII = 127;

    public static String native2ascii(String str) {
        StringBuilder sb = new StringBuilder();
        for (char c : str.toCharArray()) {
            if (c <= 127) {
                sb.append(c);
            } else {
                sb.append(String.format("\\u%04x", Integer.valueOf(c)));
            }
        }
        return sb.toString();
    }

    public static String ascii2native(String str) {
        int iTryParse;
        StringBuilder sb = new StringBuilder();
        int length = str.length();
        int i = 0;
        while (i < length) {
            char cCharAt = str.charAt(i);
            if (cCharAt != '\\' || i >= length - 5) {
                sb.append(cCharAt);
            } else {
                i++;
                char cCharAt2 = str.charAt(i);
                if (cCharAt2 == 'u' && (iTryParse = tryParse(str, i + 1)) >= 0) {
                    sb.append((char) iTryParse);
                    i += 4;
                } else {
                    sb.append(cCharAt).append(cCharAt2);
                }
            }
            i++;
        }
        return sb.toString();
    }

    private static int tryParse(String str, int i) {
        try {
            return Integer.parseInt(str.substring(i, i + 4), 16);
        } catch (NumberFormatException unused) {
            return -1;
        }
    }
}
