package org.apache.tools.ant.types.selectors.modifiedselector;

import java.io.File;

/* JADX INFO: loaded from: classes2.dex */
public class LastModifiedAlgorithm implements Algorithm {
    @Override // org.apache.tools.ant.types.selectors.modifiedselector.Algorithm
    public boolean isValid() {
        return true;
    }

    @Override // org.apache.tools.ant.types.selectors.modifiedselector.Algorithm
    public String getValue(File file) {
        long jLastModified = file.lastModified();
        if (jLastModified == 0) {
            return null;
        }
        return Long.toString(jLastModified);
    }
}
