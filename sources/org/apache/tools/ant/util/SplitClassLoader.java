package org.apache.tools.ant.util;

import org.apache.tools.ant.AntClassLoader;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.Path;

/* JADX INFO: loaded from: classes2.dex */
public final class SplitClassLoader extends AntClassLoader {
    private final String[] splitClasses;

    public SplitClassLoader(ClassLoader classLoader, Path path, Project project, String[] strArr) {
        super(classLoader, project, path, true);
        this.splitClasses = strArr;
    }

    @Override // org.apache.tools.ant.AntClassLoader, java.lang.ClassLoader
    protected synchronized Class<?> loadClass(String str, boolean z) throws ClassNotFoundException {
        Class<?> clsFindLoadedClass = findLoadedClass(str);
        if (clsFindLoadedClass != null) {
            return clsFindLoadedClass;
        }
        if (isSplit(str)) {
            Class<?> clsFindClass = findClass(str);
            if (z) {
                resolveClass(clsFindClass);
            }
            return clsFindClass;
        }
        return super.loadClass(str, z);
    }

    private boolean isSplit(String str) {
        String strSubstring = str.substring(str.lastIndexOf(46) + 1);
        for (String str2 : this.splitClasses) {
            if (strSubstring.equals(str2) || strSubstring.startsWith(str2 + '$')) {
                return true;
            }
        }
        return false;
    }
}
