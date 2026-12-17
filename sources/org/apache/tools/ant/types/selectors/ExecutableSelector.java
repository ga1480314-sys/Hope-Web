package org.apache.tools.ant.types.selectors;

import java.io.File;
import java.nio.file.Files;

/* JADX INFO: loaded from: classes2.dex */
public class ExecutableSelector implements FileSelector {
    @Override // org.apache.tools.ant.types.selectors.FileSelector
    public boolean isSelected(File file, String str, File file2) {
        return file2 != null && Files.isExecutable(file2.toPath());
    }
}
