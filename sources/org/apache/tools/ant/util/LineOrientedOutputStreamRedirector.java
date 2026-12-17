package org.apache.tools.ant.util;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes2.dex */
public class LineOrientedOutputStreamRedirector extends LineOrientedOutputStream {
    private OutputStream stream;

    public LineOrientedOutputStreamRedirector(OutputStream outputStream) {
        this.stream = outputStream;
    }

    @Override // org.apache.tools.ant.util.LineOrientedOutputStream
    protected void processLine(byte[] bArr) throws IOException {
        this.stream.write(bArr);
        this.stream.write(System.lineSeparator().getBytes());
    }

    @Override // org.apache.tools.ant.util.LineOrientedOutputStream
    protected void processLine(String str) throws IOException {
        this.stream.write(String.format("%s%n", str).getBytes());
    }

    @Override // org.apache.tools.ant.util.LineOrientedOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        super.close();
        this.stream.close();
    }

    @Override // org.apache.tools.ant.util.LineOrientedOutputStream, java.io.OutputStream, java.io.Flushable
    public void flush() throws IOException {
        super.flush();
        this.stream.flush();
    }
}
