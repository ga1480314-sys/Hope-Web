package org.apache.tools.ant.types.selectors;

import java.io.File;
import java.nio.file.Files;

/* JADX INFO: loaded from: classes2.dex */
public class SymlinkSelector implements FileSelector {
    @Override // org.apache.tools.ant.types.selectors.FileSelector
    public boolean isSelected(File file, String str, File file2) {
        return file2 != null && Files.isSymbolicLink(file2.toPath());
    }
}
