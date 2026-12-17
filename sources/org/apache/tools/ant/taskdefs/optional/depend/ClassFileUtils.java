package org.apache.tools.ant.taskdefs.optional.depend;

import org.apache.commons.lang3.ClassUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class ClassFileUtils {
    public static String convertSlashName(String str) {
        return str.replace('\\', ClassUtils.PACKAGE_SEPARATOR_CHAR).replace(FastIgnoreRule.PATH_SEPARATOR, ClassUtils.PACKAGE_SEPARATOR_CHAR);
    }

    public static String convertDotName(String str) {
        return str.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR);
    }
}
