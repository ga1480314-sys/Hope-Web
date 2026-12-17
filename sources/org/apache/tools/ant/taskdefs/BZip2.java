package org.apache.tools.ant.taskdefs;

import java.io.BufferedOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.bzip2.CBZip2OutputStream;

/* JADX INFO: loaded from: classes2.dex */
public class BZip2 extends Pack {
    /* JADX WARN: Not initialized variable reg: 3, insn: 0x0052: MOVE (r1 I:??[OBJECT, ARRAY]) = (r3 I:??[OBJECT, ARRAY]), block:B:16:0x0052 */
    @Override // org.apache.tools.ant.taskdefs.Pack
    protected void pack() throws Throwable {
        IOException e;
        OutputStream outputStream;
        OutputStream outputStream2 = null;
        try {
            try {
                BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(Files.newOutputStream(this.zipFile.toPath(), new OpenOption[0]));
                bufferedOutputStream.write(66);
                bufferedOutputStream.write(90);
                CBZip2OutputStream cBZip2OutputStream = new CBZip2OutputStream(bufferedOutputStream);
                try {
                    zipResource(getSrcResource(), cBZip2OutputStream);
                    FileUtils.close((OutputStream) cBZip2OutputStream);
                } catch (IOException e2) {
                    e = e2;
                    throw new BuildException("Problem creating bzip2 " + e.getMessage(), e, getLocation());
                }
            } catch (Throwable th) {
                th = th;
                outputStream2 = outputStream;
                FileUtils.close(outputStream2);
                throw th;
            }
        } catch (IOException e3) {
            e = e3;
        } catch (Throwable th2) {
            th = th2;
            FileUtils.close(outputStream2);
            throw th;
        }
    }

    @Override // org.apache.tools.ant.taskdefs.Pack
    protected boolean supportsNonFileResources() {
        return getClass().equals(BZip2.class);
    }
}
