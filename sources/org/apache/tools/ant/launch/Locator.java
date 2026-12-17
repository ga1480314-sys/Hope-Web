package org.apache.tools.ant.launch;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FilenameFilter;
import java.io.UnsupportedEncodingException;
import java.net.MalformedURLException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.text.StringCharacterIterator;
import java.util.Locale;
import java.util.Objects;
import java.util.function.Predicate;
import java.util.stream.Stream;
import kotlin.text.Typography;
import org.apache.commons.lang3.ClassUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public final class Locator {
    private static final int ASCII_SIZE = 128;
    private static final int BYTE_SIZE = 256;
    private static final int DEL = 127;
    public static final String ERROR_NOT_FILE_URI = "Can only handle valid file: URIs, not ";
    private static final int NIBBLE = 4;
    private static final int NIBBLE_MASK = 15;
    private static final int SPACE = 32;
    private static final int WORD = 16;
    private static boolean[] gNeedEscaping = new boolean[128];
    private static char[] gAfterEscaping1 = new char[128];
    private static char[] gAfterEscaping2 = new char[128];
    private static char[] gHexChs = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};

    static {
        for (int i = 0; i < 32; i++) {
            gNeedEscaping[i] = true;
            char[] cArr = gAfterEscaping1;
            char[] cArr2 = gHexChs;
            cArr[i] = cArr2[i >> 4];
            gAfterEscaping2[i] = cArr2[i & 15];
        }
        gNeedEscaping[127] = true;
        gAfterEscaping1[127] = '7';
        gAfterEscaping2[127] = 'F';
        char[] cArr3 = {' ', Typography.less, Typography.greater, '#', '%', Typography.quote, '{', '}', '|', '\\', '^', '~', '[', ']', '`'};
        for (int i2 = 0; i2 < 15; i2++) {
            char c = cArr3[i2];
            gNeedEscaping[c] = true;
            char[] cArr4 = gAfterEscaping1;
            char[] cArr5 = gHexChs;
            cArr4[c] = cArr5[c >> 4];
            gAfterEscaping2[c] = cArr5[c & 15];
        }
    }

    public static File getClassSource(Class<?> cls) {
        return getResourceSource(cls.getClassLoader(), cls.getName().replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR) + ".class");
    }

    public static File getResourceSource(ClassLoader classLoader, String str) {
        URL resource;
        if (classLoader == null) {
            classLoader = Locator.class.getClassLoader();
        }
        if (classLoader == null) {
            resource = ClassLoader.getSystemResource(str);
        } else {
            resource = classLoader.getResource(str);
        }
        if (resource == null) {
            return null;
        }
        String string = resource.toString();
        try {
            if (string.startsWith("jar:file:")) {
                return new File(fromJarURI(string));
            }
            if (string.startsWith("file:")) {
                return new File(fromURI(string.substring(0, string.indexOf(str))));
            }
            return null;
        } catch (IllegalArgumentException unused) {
            return null;
        }
    }

    public static String fromURI(String str) {
        URL url;
        try {
            url = new URL(str);
        } catch (MalformedURLException unused) {
            url = null;
        }
        if (url == null || !"file".equals(url.getProtocol())) {
            throw new IllegalArgumentException(ERROR_NOT_FILE_URI + str);
        }
        StringBuilder sb = new StringBuilder(url.getHost());
        if (sb.length() > 0) {
            sb.insert(0, File.separatorChar).insert(0, File.separatorChar);
        }
        String file = url.getFile();
        int iIndexOf = file.indexOf(63);
        if (iIndexOf >= 0) {
            file = file.substring(0, iIndexOf);
        }
        sb.append(file);
        String strReplace = sb.toString().replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar);
        if (File.pathSeparatorChar == ';' && strReplace.startsWith("\\") && strReplace.length() > 2 && Character.isLetter(strReplace.charAt(1)) && strReplace.lastIndexOf(58) > -1) {
            strReplace = strReplace.substring(1);
        }
        try {
            String strDecodeUri = decodeUri(strReplace);
            String property = System.getProperty("user.dir");
            int iIndexOf2 = property.indexOf(58);
            return (iIndexOf2 <= 0 || !strDecodeUri.startsWith(File.separator) || strDecodeUri.startsWith(new StringBuilder("").append(File.separator).append(File.separator).toString())) ? strDecodeUri : property.substring(0, iIndexOf2 + 1) + strDecodeUri;
        } catch (UnsupportedEncodingException e) {
            throw new IllegalStateException("Could not convert URI " + strReplace + " to path: " + e.getMessage());
        }
    }

    public static String fromJarURI(String str) {
        return fromURI(str.substring(4, str.indexOf("!/")));
    }

    public static String decodeUri(String str) throws UnsupportedEncodingException {
        if (!str.contains("%")) {
            return str;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(str.length());
        StringCharacterIterator stringCharacterIterator = new StringCharacterIterator(str);
        for (char cFirst = stringCharacterIterator.first(); cFirst != 65535; cFirst = stringCharacterIterator.next()) {
            if (cFirst == '%') {
                char next = stringCharacterIterator.next();
                if (next != 65535) {
                    int iDigit = Character.digit(next, 16);
                    char next2 = stringCharacterIterator.next();
                    if (next2 != 65535) {
                        byteArrayOutputStream.write((char) ((iDigit << 4) + Character.digit(next2, 16)));
                    }
                }
            } else if (cFirst >= 0 && cFirst < 128) {
                byteArrayOutputStream.write(cFirst);
            } else {
                byte[] bytes = String.valueOf(cFirst).getBytes(StandardCharsets.UTF_8);
                byteArrayOutputStream.write(bytes, 0, bytes.length);
            }
        }
        return byteArrayOutputStream.toString(StandardCharsets.UTF_8.name());
    }

    public static String encodeURI(String str) {
        char cCharAt;
        int length = str.length();
        StringBuilder sb = null;
        int i = 0;
        while (i < length && (cCharAt = str.charAt(i)) < 128) {
            if (gNeedEscaping[cCharAt]) {
                if (sb == null) {
                    sb = new StringBuilder(str.substring(0, i));
                }
                sb.append('%');
                sb.append(gAfterEscaping1[cCharAt]);
                sb.append(gAfterEscaping2[cCharAt]);
            } else if (sb != null) {
                sb.append(cCharAt);
            }
            i++;
        }
        if (i < length) {
            if (sb == null) {
                sb = new StringBuilder(str.substring(0, i));
            }
            for (byte b : str.substring(i).getBytes(StandardCharsets.UTF_8)) {
                if (b < 0) {
                    int i2 = b + 256;
                    sb.append('%');
                    sb.append(gHexChs[i2 >> 4]);
                    sb.append(gHexChs[i2 & 15]);
                } else if (gNeedEscaping[b]) {
                    sb.append('%');
                    sb.append(gAfterEscaping1[b]);
                    sb.append(gAfterEscaping2[b]);
                } else {
                    sb.append((char) b);
                }
            }
        }
        return sb == null ? str : sb.toString();
    }

    @Deprecated
    public static URL fileToURL(File file) throws MalformedURLException {
        return new URL(file.toURI().toASCIIString());
    }

    public static File getToolsJar() {
        boolean z = true;
        try {
            try {
                Class.forName("com.sun.tools.javac.Main");
            } catch (Exception unused) {
                z = false;
            }
        } catch (Exception unused2) {
            Class.forName("sun.tools.javac.Main");
        }
        if (z) {
            return null;
        }
        String str = File.separator + Launcher.ANT_PRIVATELIB + File.separator + "tools.jar";
        String property = System.getProperty("java.home");
        File file = new File(property + str);
        if (file.exists()) {
            return file;
        }
        if (property.toLowerCase(Locale.ENGLISH).endsWith(File.separator + "jre")) {
            file = new File(property.substring(0, property.length() - 4) + str);
        }
        if (file.exists()) {
            return file;
        }
        return null;
    }

    public static URL[] getLocationURLs(File file) throws MalformedURLException {
        return getLocationURLs(file, ".jar");
    }

    public static URL[] getLocationURLs(File file, final String... strArr) throws MalformedURLException {
        URL[] urlArr = new URL[0];
        if (!file.exists()) {
            return urlArr;
        }
        if (!file.isDirectory()) {
            URL[] urlArr2 = new URL[1];
            String lowerCase = file.getPath().toLowerCase(Locale.ENGLISH);
            for (String str : strArr) {
                if (lowerCase.endsWith(str)) {
                    urlArr2[0] = fileToURL(file);
                    break;
                }
            }
            return urlArr2;
        }
        File[] fileArrListFiles = file.listFiles(new FilenameFilter() { // from class: org.apache.tools.ant.launch.Locator$$ExternalSyntheticLambda1
            @Override // java.io.FilenameFilter
            public final boolean accept(File file2, String str2) {
                return Locator.lambda$getLocationURLs$0(strArr, file2, str2);
            }
        });
        URL[] urlArr3 = new URL[fileArrListFiles.length];
        for (int i = 0; i < fileArrListFiles.length; i++) {
            urlArr3[i] = fileToURL(fileArrListFiles[i]);
        }
        return urlArr3;
    }

    static /* synthetic */ boolean lambda$getLocationURLs$0(String[] strArr, File file, String str) {
        final String lowerCase = str.toLowerCase(Locale.ENGLISH);
        Stream streamOf = Stream.of((Object[]) strArr);
        Objects.requireNonNull(lowerCase);
        return streamOf.anyMatch(new Predicate() { // from class: org.apache.tools.ant.launch.Locator$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return lowerCase.endsWith((String) obj);
            }
        });
    }

    private Locator() {
    }
}
