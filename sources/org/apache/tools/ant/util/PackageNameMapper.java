package org.apache.tools.ant.util;

import java.io.File;
import org.apache.commons.lang3.ClassUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class PackageNameMapper extends GlobPatternMapper {
    @Override // org.apache.tools.ant.util.GlobPatternMapper
    protected String extractVariablePart(String str) {
        String strSubstring = str.substring(this.prefixLength, str.length() - this.postfixLength);
        if (getHandleDirSep()) {
            strSubstring = strSubstring.replace(FastIgnoreRule.PATH_SEPARATOR, ClassUtils.PACKAGE_SEPARATOR_CHAR).replace('\\', ClassUtils.PACKAGE_SEPARATOR_CHAR);
        }
        return strSubstring.replace(File.separatorChar, ClassUtils.PACKAGE_SEPARATOR_CHAR);
    }
}
