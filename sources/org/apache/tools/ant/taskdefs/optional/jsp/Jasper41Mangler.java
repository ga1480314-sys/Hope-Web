package org.apache.tools.ant.taskdefs.optional.jsp;

import java.io.File;

/* JADX INFO: loaded from: classes2.dex */
public class Jasper41Mangler implements JspMangler {
    @Override // org.apache.tools.ant.taskdefs.optional.jsp.JspMangler
    public String mapPath(String str) {
        return null;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.jsp.JspMangler
    public String mapJspToJavaName(File file) {
        String absolutePath = file.getAbsolutePath();
        int iLastIndexOf = absolutePath.lastIndexOf(File.separatorChar) + 1;
        StringBuilder sb = new StringBuilder(absolutePath.length() - iLastIndexOf);
        if (!Character.isJavaIdentifierStart(absolutePath.charAt(iLastIndexOf)) || absolutePath.charAt(iLastIndexOf) == '_') {
            sb.append('_');
        }
        for (char c : absolutePath.substring(iLastIndexOf).toCharArray()) {
            if (Character.isJavaIdentifierPart(c)) {
                sb.append(c);
            } else if (c == '.') {
                sb.append('_');
            } else {
                sb.append(mangleChar(c));
            }
        }
        return sb.toString();
    }

    private static String mangleChar(char c) {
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
