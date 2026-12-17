package org.apache.tools.ant.taskdefs;

import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.bzip2.CBZip2InputStream;

/* JADX INFO: loaded from: classes2.dex */
public class BUnzip2 extends Unpack {
    private static final int BUFFER_SIZE = 8192;
    private static final String DEFAULT_EXTENSION = ".bz2";

    @Override // org.apache.tools.ant.taskdefs.Unpack
    protected String getDefaultExtension() {
        return DEFAULT_EXTENSION;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v5, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r1v10, types: [java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r1v13, types: [java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r1v5, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r1v7 */
    @Override // org.apache.tools.ant.taskdefs.Unpack
    protected void extract() throws Throwable {
        InputStream inputStream;
        BufferedInputStream bufferedInputStream;
        BufferedInputStream bufferedInputStream2;
        Throwable th;
        IOException e;
        Object obj;
        if (this.srcResource.getLastModified() <= this.dest.lastModified()) {
            return;
        }
        ?? Append = new StringBuilder("Expanding ").append(this.srcResource.getName()).append(" to ");
        ?? absolutePath = this.dest.getAbsolutePath();
        log(Append.append(absolutePath).toString());
        try {
            try {
                absolutePath = Files.newOutputStream(this.dest.toPath(), new OpenOption[0]);
                try {
                    inputStream = this.srcResource.getInputStream();
                    try {
                        bufferedInputStream = new BufferedInputStream(inputStream);
                        try {
                            if (bufferedInputStream.read() != 66) {
                                throw new BuildException("Invalid bz2 file.", getLocation());
                            }
                            if (bufferedInputStream.read() != 90) {
                                throw new BuildException("Invalid bz2 file.", getLocation());
                            }
                            CBZip2InputStream cBZip2InputStream = new CBZip2InputStream(bufferedInputStream, true);
                            try {
                                byte[] bArr = new byte[8192];
                                int i = 0;
                                do {
                                    absolutePath.write(bArr, 0, i);
                                    i = cBZip2InputStream.read(bArr, 0, 8192);
                                } while (i != -1);
                                FileUtils.close((InputStream) bufferedInputStream);
                                FileUtils.close(inputStream);
                                FileUtils.close((OutputStream) absolutePath);
                                FileUtils.close((InputStream) cBZip2InputStream);
                            } catch (IOException e2) {
                                e = e2;
                                throw new BuildException("Problem expanding bzip2 " + e.getMessage(), e, getLocation());
                            }
                        } catch (IOException e3) {
                            e = e3;
                            e = e;
                            throw new BuildException("Problem expanding bzip2 " + e.getMessage(), e, getLocation());
                        } catch (Throwable th2) {
                            th = th2;
                            bufferedInputStream2 = null;
                            th = th;
                            FileUtils.close((InputStream) bufferedInputStream);
                            FileUtils.close(inputStream);
                            FileUtils.close((OutputStream) absolutePath);
                            FileUtils.close((InputStream) bufferedInputStream2);
                            throw th;
                        }
                    } catch (IOException e4) {
                        e = e4;
                        obj = null;
                        e = e;
                        throw new BuildException("Problem expanding bzip2 " + e.getMessage(), e, getLocation());
                    } catch (Throwable th3) {
                        th = th3;
                        bufferedInputStream = null;
                        bufferedInputStream2 = bufferedInputStream;
                        th = th;
                        FileUtils.close((InputStream) bufferedInputStream);
                        FileUtils.close(inputStream);
                        FileUtils.close((OutputStream) absolutePath);
                        FileUtils.close((InputStream) bufferedInputStream2);
                        throw th;
                    }
                } catch (IOException e5) {
                    e = e5;
                    obj = null;
                } catch (Throwable th4) {
                    th = th4;
                    inputStream = null;
                    bufferedInputStream = null;
                }
            } catch (Throwable th5) {
                th = th5;
            }
        } catch (IOException e6) {
            e = e6;
        } catch (Throwable th6) {
            inputStream = null;
            bufferedInputStream = null;
            bufferedInputStream2 = null;
            th = th6;
            absolutePath = 0;
        }
    }

    @Override // org.apache.tools.ant.taskdefs.Unpack
    protected boolean supportsNonFileResources() {
        return getClass().equals(BUnzip2.class);
    }
}
