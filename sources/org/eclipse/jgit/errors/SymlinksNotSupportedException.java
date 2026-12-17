package org.eclipse.jgit.errors;

import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public class SymlinksNotSupportedException extends IOException {
    private static final long serialVersionUID = 1;

    public SymlinksNotSupportedException(String str) {
        super(str);
    }
}
