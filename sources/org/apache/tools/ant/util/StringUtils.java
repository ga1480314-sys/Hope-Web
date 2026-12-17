package org.apache.tools.ant.util;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.io.Writer;
import java.util.Arrays;
import java.util.Collection;
import java.util.Vector;
import java.util.function.Function;
import java.util.stream.Collector;
import java.util.stream.Collectors;
import org.apache.commons.lang3.CharUtils;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public final class StringUtils {
    private static final long GIGABYTE = 1073741824;
    private static final long KILOBYTE = 1024;

    @Deprecated
    public static final String LINE_SEP = System.lineSeparator();
    private static final long MEGABYTE = 1048576;
    private static final long PETABYTE = 1125899906842624L;
    private static final long TERABYTE = 1099511627776L;

    private StringUtils() {
    }

    public static Vector<String> lineSplit(String str) {
        return split(str, 10);
    }

    public static Vector<String> split(String str, int i) {
        Vector<String> vector = new Vector<>();
        int i2 = 0;
        while (true) {
            int iIndexOf = str.indexOf(i, i2);
            if (iIndexOf != -1) {
                vector.addElement(str.substring(i2, iIndexOf));
                i2 = iIndexOf + 1;
            } else {
                vector.addElement(str.substring(i2));
                return vector;
            }
        }
    }

    @Deprecated
    public static String replace(String str, String str2, String str3) {
        return str.replace(str2, str3);
    }

    public static String getStackTrace(Throwable th) {
        StringWriter stringWriter = new StringWriter();
        PrintWriter printWriter = new PrintWriter((Writer) stringWriter, true);
        th.printStackTrace(printWriter);
        printWriter.flush();
        printWriter.close();
        return stringWriter.toString();
    }

    public static boolean endsWith(StringBuffer stringBuffer, String str) {
        if (str.length() > stringBuffer.length()) {
            return false;
        }
        int length = stringBuffer.length() - 1;
        for (int length2 = str.length() - 1; length2 >= 0; length2--) {
            if (stringBuffer.charAt(length) != str.charAt(length2)) {
                return false;
            }
            length--;
        }
        return true;
    }

    public static String resolveBackSlash(String str) {
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        for (char c : str.toCharArray()) {
            if (z) {
                if (c != '\\') {
                    if (c != 'f') {
                        if (c == 'n') {
                            sb.append('\n');
                        } else {
                            switch (c) {
                                case 'r':
                                    sb.append(CharUtils.CR);
                                    break;
                                case 's':
                                    sb.append(" \t\n\r\f");
                                    break;
                                case 't':
                                    sb.append('\t');
                                    break;
                                default:
                                    sb.append(c);
                                    break;
                            }
                        }
                    } else {
                        sb.append('\f');
                    }
                } else {
                    sb.append('\\');
                }
                z = false;
            } else if (c == '\\') {
                z = true;
            } else {
                sb.append(c);
            }
        }
        return sb.toString();
    }

    public static long parseHumanSizes(String str) throws Exception {
        long j;
        char cCharAt = str.charAt(0);
        int i = 1;
        long j2 = 1;
        if (cCharAt == '+') {
            str = str.substring(1);
        } else if (cCharAt == '-') {
            str = str.substring(1);
            j2 = -1;
        }
        char cCharAt2 = str.charAt(str.length() - 1);
        if (!Character.isDigit(cCharAt2)) {
            if (cCharAt2 == 'G') {
                j = GIGABYTE;
            } else if (cCharAt2 == 'K') {
                j = 1024;
            } else if (cCharAt2 == 'M') {
                j = MEGABYTE;
            } else if (cCharAt2 != 'P') {
                if (cCharAt2 != 'T') {
                    i = 0;
                } else {
                    j = TERABYTE;
                }
                str = str.substring(0, str.length() - i);
            } else {
                j = PETABYTE;
            }
            j2 *= j;
            str = str.substring(0, str.length() - i);
        }
        try {
            return j2 * Long.parseLong(str);
        } catch (NumberFormatException e) {
            throw new BuildException("Failed to parse \"" + str + "\"", e);
        }
    }

    public static String removeSuffix(String str, String str2) {
        return str.endsWith(str2) ? str.substring(0, str.length() - str2.length()) : str;
    }

    public static String removePrefix(String str, String str2) {
        return str.startsWith(str2) ? str.substring(str2.length()) : str;
    }

    public static String join(Collection<?> collection, CharSequence charSequence) {
        return collection == null ? "" : (String) collection.stream().map(new Function() { // from class: org.apache.tools.ant.util.StringUtils$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return String.valueOf(obj);
            }
        }).collect(joining(charSequence));
    }

    public static String join(Object[] objArr, CharSequence charSequence) {
        return objArr == null ? "" : join(Arrays.asList(objArr), charSequence);
    }

    private static Collector<CharSequence, ?, String> joining(CharSequence charSequence) {
        return charSequence == null ? Collectors.joining() : Collectors.joining(charSequence);
    }

    public static String trimToNull(String str) {
        if (str == null) {
            return null;
        }
        String strTrim = str.trim();
        if (strTrim.isEmpty()) {
            return null;
        }
        return strTrim;
    }
}
