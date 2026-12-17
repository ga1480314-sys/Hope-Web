package org.apache.tools.ant.util;

import java.io.OutputStream;

/* JADX INFO: loaded from: classes2.dex */
public class NullOutputStream extends OutputStream {
    public static NullOutputStream INSTANCE = new NullOutputStream();

    @Override // java.io.OutputStream
    public void write(int i) {
    }

    @Override // java.io.OutputStream
    public void write(byte[] bArr) {
    }

    @Override // java.io.OutputStream
    public void write(byte[] bArr, int i, int i2) {
    }

    private NullOutputStream() {
    }
}
