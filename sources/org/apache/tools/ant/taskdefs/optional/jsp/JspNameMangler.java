package org.apache.tools.ant.taskdefs.optional.jsp;

import java.io.File;
import org.apache.commons.text.lookup.StringLookupFactory;
import org.apache.tools.ant.util.StringUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class JspNameMangler implements JspMangler {
    public static final String[] keywords = {"assert", "abstract", "boolean", "break", "byte", "case", "catch", "char", "class", StringLookupFactory.KEY_CONST, "continue", "default", "do", "double", "else", "extends", "final", "finally", "float", "for", "goto", "if", "implements", "import", "instanceof", "int", "interface", "long", "native", "new", "package", "private", "protected", "public", "return", "short", "static", "super", "switch", "synchronized", "this", "throw", "throws", "transient", "try", "void", "volatile", "while"};

    @Override // org.apache.tools.ant.taskdefs.optional.jsp.JspMangler
    public String mapPath(String str) {
        return null;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.jsp.JspMangler
    public String mapJspToJavaName(File file) {
        return mapJspToBaseName(file) + ".java";
    }

    private String mapJspToBaseName(File file) {
        String strStripExtension = stripExtension(file);
        for (String str : keywords) {
            if (strStripExtension.equals(str)) {
                strStripExtension = strStripExtension + "%";
                break;
            }
        }
        StringBuilder sb = new StringBuilder(strStripExtension.length());
        char cCharAt = strStripExtension.charAt(0);
        if (Character.isJavaIdentifierStart(cCharAt)) {
            sb.append(cCharAt);
        } else {
            sb.append(mangleChar(cCharAt));
        }
        for (char c : strStripExtension.substring(1).toCharArray()) {
            if (Character.isJavaIdentifierPart(c)) {
                sb.append(c);
            } else {
                sb.append(mangleChar(c));
            }
        }
        return sb.toString();
    }

    private String stripExtension(File file) {
        return StringUtils.removeSuffix(file.getName(), ".jsp");
    }

    private static String mangleChar(char c) {
        if (c == File.separatorChar) {
            c = FastIgnoreRule.PATH_SEPARATOR;
        }
        String hexString = Integer.toHexString(c);
        int length = 5 - hexString.length();
        char[] cArr = new char[6];
        int i = 0;
        cArr[0] = '_';
        for (int i2 = 1; i2 <= length; i2++) {
            cArr[i2] = '0';
        }
        int i3 = length + 1;
        while (i3 < 6) {
            cArr[i3] = hexString.charAt(i);
            i3++;
            i++;
        }
        return new String(cArr);
    }
}
