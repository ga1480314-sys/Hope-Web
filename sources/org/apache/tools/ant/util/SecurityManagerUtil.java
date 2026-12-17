package org.apache.tools.ant.util;

import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.Project;

/* JADX INFO: loaded from: classes2.dex */
public final class SecurityManagerUtil {
    private static final boolean isJava18OrHigher = JavaEnvUtils.isAtLeastJavaVersion("18");
    private static final boolean sysPropWarnOnSecMgrUsage = Boolean.getBoolean(MagicNames.WARN_SECURITY_MANAGER_USAGE);

    public static boolean isSetSecurityManagerAllowed() {
        return !isJava18OrHigher;
    }

    public static boolean warnOnSecurityManagerUsage(Project project) {
        if (project == null) {
            return sysPropWarnOnSecMgrUsage;
        }
        String property = project.getProperty(MagicNames.WARN_SECURITY_MANAGER_USAGE);
        if (property == null) {
            return sysPropWarnOnSecMgrUsage;
        }
        return Boolean.parseBoolean(property);
    }
}
