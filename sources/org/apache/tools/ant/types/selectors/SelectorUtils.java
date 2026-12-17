package org.apache.tools.ant.types.selectors;

import java.io.File;
import java.util.StringTokenizer;
import java.util.Vector;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.util.FileUtils;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes2.dex */
public final class SelectorUtils {
    public static final String DEEP_TREE_MATCH = "**";
    private static final SelectorUtils instance = new SelectorUtils();
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();

    private SelectorUtils() {
    }

    public static SelectorUtils getInstance() {
        return instance;
    }

    public static boolean matchPatternStart(String str, String str2) {
        return matchPatternStart(str, str2, true);
    }

    public static boolean matchPatternStart(String str, String str2, boolean z) {
        if (str2.startsWith(File.separator) != str.startsWith(File.separator)) {
            return false;
        }
        return matchPatternStart(tokenizePathAsArray(str), tokenizePathAsArray(str2), z);
    }

    static boolean matchPatternStart(String[] strArr, String[] strArr2, boolean z) {
        int length = strArr.length - 1;
        int length2 = strArr2.length - 1;
        int i = 0;
        int i2 = 0;
        while (i <= length && i2 <= length2) {
            String str = strArr[i];
            if (str.equals(DEEP_TREE_MATCH)) {
                break;
            }
            if (!match(str, strArr2[i2], z)) {
                return false;
            }
            i++;
            i2++;
        }
        return i2 > length2 || i <= length;
    }

    public static boolean matchPath(String str, String str2) {
        return matchPath(tokenizePathAsArray(str), tokenizePathAsArray(str2), true);
    }

    public static boolean matchPath(String str, String str2, boolean z) {
        return matchPath(tokenizePathAsArray(str), tokenizePathAsArray(str2), z);
    }

    /* JADX WARN: Multi-variable type inference failed */
    static boolean matchPath(String[] strArr, String[] strArr2, boolean z) {
        int i;
        int i2 = 1;
        int length = strArr.length - 1;
        int length2 = strArr2.length - 1;
        int i3 = 0;
        int i4 = 0;
        int i5 = 0;
        while (i4 <= length && i5 <= length2) {
            String str = strArr[i4];
            if (str.equals(DEEP_TREE_MATCH)) {
                break;
            }
            if (!match(str, strArr2[i5], z)) {
                return false;
            }
            i4++;
            i5++;
        }
        if (i5 > length2) {
            while (i4 <= length) {
                if (!strArr[i4].equals(DEEP_TREE_MATCH)) {
                    return false;
                }
                i4++;
            }
            return true;
        }
        if (i4 > length) {
            return false;
        }
        while (i4 <= length && i5 <= length2) {
            String str2 = strArr[length];
            if (str2.equals(DEEP_TREE_MATCH)) {
                break;
            }
            if (!match(str2, strArr2[length2], z)) {
                return false;
            }
            length--;
            length2--;
        }
        if (i5 > length2) {
            while (i4 <= length) {
                if (!strArr[i4].equals(DEEP_TREE_MATCH)) {
                    return false;
                }
                i4++;
            }
            return true;
        }
        while (i4 != length && i5 <= length2) {
            int i6 = i4 + 1;
            int i7 = i6;
            while (true) {
                if (i7 > length) {
                    i7 = -1;
                    break;
                }
                if (strArr[i7].equals(DEEP_TREE_MATCH)) {
                    break;
                }
                i7++;
            }
            if (i7 == i6) {
                i4 = i6;
            } else {
                int i8 = (i7 - i4) - i2;
                int i9 = (length2 - i5) + i2;
                int i10 = i3;
                while (true) {
                    if (i10 > i9 - i8) {
                        i = -1;
                        break;
                    }
                    int i11 = i3;
                    while (true) {
                        if (i11 >= i8) {
                            i = i5 + i10;
                            break;
                        }
                        if (!match(strArr[i4 + i11 + 1], strArr2[i5 + i10 + i11], z)) {
                            break;
                        }
                        i11++;
                    }
                    i10++;
                    i3 = 0;
                }
                if (i == -1) {
                    return false;
                }
                i5 = i + i8;
                i3 = 0;
                i4 = i7;
                i2 = 1;
            }
        }
        boolean z2 = i3;
        while (i4 <= length) {
            if (!DEEP_TREE_MATCH.equals(strArr[i4])) {
                return z2;
            }
            i4++;
        }
        return true;
    }

    public static boolean match(String str, String str2) {
        return match(str, str2, true);
    }

    public static boolean match(String str, String str2, boolean z) {
        char c;
        boolean z2;
        int i;
        char[] charArray = str.toCharArray();
        char[] charArray2 = str2.toCharArray();
        int i2 = 1;
        int length = charArray.length - 1;
        int length2 = charArray2.length - 1;
        int length3 = charArray.length;
        int i3 = 0;
        while (true) {
            c = '*';
            if (i3 >= length3) {
                z2 = false;
                break;
            }
            if (charArray[i3] == '*') {
                z2 = true;
                break;
            }
            i3++;
        }
        char c2 = '?';
        if (!z2) {
            if (length != length2) {
                return false;
            }
            for (int i4 = 0; i4 <= length; i4++) {
                char c3 = charArray[i4];
                if (c3 != '?' && different(z, c3, charArray2[i4])) {
                    return false;
                }
            }
            return true;
        }
        if (length == 0) {
            return true;
        }
        int i5 = 0;
        int i6 = 0;
        while (true) {
            char c4 = charArray[i5];
            if (c4 == '*' || i6 > length2) {
                if (i6 > length2) {
                    return allStars(charArray, i5, length);
                }
                while (true) {
                    char c5 = charArray[length];
                    if (c5 == '*' || i6 > length2) {
                        break;
                    }
                    if (c5 != '?' && different(z, c5, charArray2[length2])) {
                        return false;
                    }
                    length--;
                    length2--;
                }
                if (i6 > length2) {
                    return allStars(charArray, i5, length);
                }
                while (true) {
                    if (i5 == length || i6 > length2) {
                        return allStars(charArray, i5, length);
                    }
                    int i7 = i5 + 1;
                    int i8 = i7;
                    while (true) {
                        if (i8 > length) {
                            i8 = -1;
                            break;
                        }
                        if (charArray[i8] == c) {
                            break;
                        }
                        i8++;
                    }
                    if (i8 == i7) {
                        i5 = i7;
                    } else {
                        int i9 = (i8 - i5) - i2;
                        int i10 = (length2 - i6) + i2;
                        int i11 = 0;
                        while (true) {
                            if (i11 > i10 - i9) {
                                i = -1;
                                break;
                            }
                            int i12 = 0;
                            while (true) {
                                if (i12 >= i9) {
                                    i = i6 + i11;
                                    break;
                                }
                                char c6 = charArray[i5 + i12 + 1];
                                if (c6 == c2 || !different(z, c6, charArray2[i6 + i11 + i12])) {
                                    i12++;
                                    c2 = '?';
                                }
                            }
                            i11++;
                            c2 = '?';
                        }
                        if (i == -1) {
                            return false;
                        }
                        i6 = i + i9;
                        i5 = i8;
                        i2 = 1;
                        c2 = '?';
                        c = '*';
                    }
                }
            } else {
                if (c4 != '?' && different(z, c4, charArray2[i6])) {
                    return false;
                }
                i5++;
                i6++;
            }
        }
    }

    private static boolean allStars(char[] cArr, int i, int i2) {
        while (i <= i2) {
            if (cArr[i] != '*') {
                return false;
            }
            i++;
        }
        return true;
    }

    private static boolean different(boolean z, char c, char c2) {
        if (z) {
            if (c != c2) {
                return true;
            }
        } else if (Character.toUpperCase(c) != Character.toUpperCase(c2)) {
            return true;
        }
        return false;
    }

    public static Vector<String> tokenizePath(String str) {
        return tokenizePath(str, File.separator);
    }

    public static Vector<String> tokenizePath(String str, String str2) {
        Vector<String> vector = new Vector<>();
        if (FileUtils.isAbsolutePath(str)) {
            String[] strArrDissect = FILE_UTILS.dissect(str);
            vector.add(strArrDissect[0]);
            str = strArrDissect[1];
        }
        StringTokenizer stringTokenizer = new StringTokenizer(str, str2);
        while (stringTokenizer.hasMoreTokens()) {
            vector.addElement(stringTokenizer.nextToken());
        }
        return vector;
    }

    static String[] tokenizePathAsArray(String str) {
        String str2;
        int i = 1;
        if (FileUtils.isAbsolutePath(str)) {
            String[] strArrDissect = FILE_UTILS.dissect(str);
            str2 = strArrDissect[0];
            str = strArrDissect[1];
        } else {
            str2 = null;
        }
        char c = File.separatorChar;
        int length = str.length();
        int i2 = 0;
        int i3 = 0;
        for (int i4 = 0; i4 < length; i4++) {
            if (str.charAt(i4) == c) {
                if (i4 != i2) {
                    i3++;
                }
                i2 = i4 + 1;
            }
        }
        if (length != i2) {
            i3++;
        }
        String[] strArr = new String[i3 + (str2 == null ? 0 : 1)];
        if (str2 != null) {
            strArr[0] = str2;
        } else {
            i = 0;
        }
        int i5 = 0;
        for (int i6 = 0; i6 < length; i6++) {
            if (str.charAt(i6) == c) {
                if (i6 != i5) {
                    strArr[i] = str.substring(i5, i6);
                    i++;
                }
                i5 = i6 + 1;
            }
        }
        if (length != i5) {
            strArr[i] = str.substring(i5);
        }
        return strArr;
    }

    public static boolean isOutOfDate(File file, File file2, int i) {
        return file.exists() && (!file2.exists() || file.lastModified() - ((long) i) > file2.lastModified());
    }

    public static boolean isOutOfDate(Resource resource, Resource resource2, int i) {
        return isOutOfDate(resource, resource2, i);
    }

    public static boolean isOutOfDate(Resource resource, Resource resource2, long j) {
        long lastModified = resource.getLastModified();
        long lastModified2 = resource2.getLastModified();
        return resource.isExists() && (lastModified == 0 || lastModified2 == 0 || lastModified - j > lastModified2);
    }

    public static String removeWhitespace(String str) {
        StringBuilder sb = new StringBuilder();
        if (str != null) {
            StringTokenizer stringTokenizer = new StringTokenizer(str);
            while (stringTokenizer.hasMoreTokens()) {
                sb.append(stringTokenizer.nextToken());
            }
        }
        return sb.toString();
    }

    public static boolean hasWildcards(String str) {
        return str.contains(Marker.ANY_MARKER) || str.contains("?");
    }

    public static String rtrimWildcardTokens(String str) {
        return new TokenizedPattern(str).rtrimWildcardTokens().toString();
    }
}
