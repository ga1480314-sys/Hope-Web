package org.apache.commons.lang3;

import com.umeng.analytics.pro.d;
import java.util.Objects;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class ClassPathUtils {
    public static String packageToPath(String str) {
        return ((String) Objects.requireNonNull(str, "path")).replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR);
    }

    public static String pathToPackage(String str) {
        return ((String) Objects.requireNonNull(str, "path")).replace(FastIgnoreRule.PATH_SEPARATOR, ClassUtils.PACKAGE_SEPARATOR_CHAR);
    }

    public static String toFullyQualifiedName(Class<?> cls, String str) {
        Objects.requireNonNull(cls, d.R);
        Objects.requireNonNull(str, "resourceName");
        return toFullyQualifiedName(cls.getPackage(), str);
    }

    public static String toFullyQualifiedName(Package r1, String str) {
        Objects.requireNonNull(r1, d.R);
        Objects.requireNonNull(str, "resourceName");
        return r1.getName() + BranchConfig.LOCAL_REPOSITORY + str;
    }

    public static String toFullyQualifiedPath(Class<?> cls, String str) {
        Objects.requireNonNull(cls, d.R);
        Objects.requireNonNull(str, "resourceName");
        return toFullyQualifiedPath(cls.getPackage(), str);
    }

    public static String toFullyQualifiedPath(Package r1, String str) {
        Objects.requireNonNull(r1, d.R);
        Objects.requireNonNull(str, "resourceName");
        return packageToPath(r1.getName()) + "/" + str;
    }
}
