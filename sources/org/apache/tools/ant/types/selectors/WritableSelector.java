package org.apache.tools.ant.types.selectors;

import java.io.File;

/* JADX INFO: loaded from: classes2.dex */
public class WritableSelector implements FileSelector {
    @Override // org.apache.tools.ant.types.selectors.FileSelector
    public boolean isSelected(File file, String str, File file2) {
        return file2 != null && file2.canWrite();
    }
}
