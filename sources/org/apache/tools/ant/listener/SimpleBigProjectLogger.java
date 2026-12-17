package org.apache.tools.ant.listener;

import org.apache.commons.lang3.ClassUtils;
import org.apache.tools.ant.BuildEvent;
import org.apache.tools.ant.NoBannerLogger;

/* JADX INFO: loaded from: classes2.dex */
public class SimpleBigProjectLogger extends NoBannerLogger {
    @Override // org.apache.tools.ant.NoBannerLogger
    protected String extractTargetName(BuildEvent buildEvent) {
        String strExtractTargetName = super.extractTargetName(buildEvent);
        String strExtractProjectName = extractProjectName(buildEvent);
        return (strExtractProjectName == null || strExtractTargetName == null) ? strExtractTargetName : strExtractProjectName + ClassUtils.PACKAGE_SEPARATOR_CHAR + strExtractTargetName;
    }
}
