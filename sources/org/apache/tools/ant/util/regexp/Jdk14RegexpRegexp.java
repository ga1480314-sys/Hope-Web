package org.apache.tools.ant.util.regexp;

import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class Jdk14RegexpRegexp extends Jdk14RegexpMatcher implements Regexp {
    private static final int DECIMAL = 10;

    protected int getSubsOptions(int i) {
        return RegexpUtil.hasFlag(i, 16) ? 16 : 1;
    }

    @Override // org.apache.tools.ant.util.regexp.Regexp
    public String substitute(String str, String str2, int i) throws BuildException {
        StringBuilder sb = new StringBuilder();
        int i2 = 0;
        while (i2 < str2.length()) {
            char cCharAt = str2.charAt(i2);
            if (cCharAt == '$') {
                sb.append("\\$");
            } else if (cCharAt == '\\') {
                i2++;
                if (i2 < str2.length()) {
                    char cCharAt2 = str2.charAt(i2);
                    int iDigit = Character.digit(cCharAt2, 10);
                    if (iDigit > -1) {
                        sb.append('$').append(iDigit);
                    } else {
                        sb.append(cCharAt2);
                    }
                } else {
                    sb.append('\\');
                }
            } else {
                sb.append(cCharAt);
            }
            i2++;
        }
        int subsOptions = getSubsOptions(i);
        Pattern compiledPattern = getCompiledPattern(i);
        StringBuffer stringBuffer = new StringBuffer();
        Matcher matcher = compiledPattern.matcher(str);
        if (RegexpUtil.hasFlag(subsOptions, 16)) {
            stringBuffer.append(matcher.replaceAll(sb.toString()));
        } else if (matcher.find()) {
            matcher.appendReplacement(stringBuffer, sb.toString());
            matcher.appendTail(stringBuffer);
        } else {
            stringBuffer.append(str);
        }
        return stringBuffer.toString();
    }
}
