package org.apache.tools.ant.taskdefs;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.InvocationTargetException;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.zip.GZIPInputStream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.util.FileNameMapper;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.bzip2.CBZip2InputStream;
import org.apache.tools.tar.TarEntry;
import org.apache.tools.tar.TarInputStream;
import org.bouncycastle.pqc.math.linearalgebra.Matrix;

/* JADX INFO: loaded from: classes2.dex */
public class Untar extends Expand {
    private UntarCompressionMethod compression;

    public Untar() {
        super(null);
        this.compression = new UntarCompressionMethod();
    }

    public void setCompression(UntarCompressionMethod untarCompressionMethod) {
        this.compression = untarCompressionMethod;
    }

    @Override // org.apache.tools.ant.taskdefs.Expand
    public void setScanForUnicodeExtraFields(boolean z) {
        throw new BuildException("The " + getTaskName() + " task doesn't support the encoding attribute", getLocation());
    }

    @Override // org.apache.tools.ant.taskdefs.Expand
    protected void expandFile(FileUtils fileUtils, File file, File file2) {
        if (!file.exists()) {
            throw new BuildException("Unable to untar " + file + " as the file does not exist", getLocation());
        }
        try {
            InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
            try {
                expandStream(file.getPath(), inputStreamNewInputStream, file2);
                if (inputStreamNewInputStream != null) {
                    inputStreamNewInputStream.close();
                }
            } catch (Throwable th) {
                if (inputStreamNewInputStream != null) {
                    try {
                        inputStreamNewInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException("Error while expanding " + file.getPath() + "\n" + e.toString(), e, getLocation());
        }
    }

    @Override // org.apache.tools.ant.taskdefs.Expand
    protected void expandResource(Resource resource, File file) {
        if (!resource.isExists()) {
            throw new BuildException("Unable to untar " + resource.getName() + " as the it does not exist", getLocation());
        }
        try {
            InputStream inputStream = resource.getInputStream();
            try {
                expandStream(resource.getName(), inputStream, file);
                if (inputStream != null) {
                    inputStream.close();
                }
            } catch (Throwable th) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException("Error while expanding " + resource.getName(), e, getLocation());
        }
    }

    private void expandStream(String str, InputStream inputStream, File file) throws IOException {
        TarInputStream tarInputStream = new TarInputStream(this.compression.decompress(str, new BufferedInputStream(inputStream)), getEncoding());
        try {
            log("Expanding: " + str + " into " + file, 2);
            FileNameMapper mapper = getMapper();
            boolean z = true;
            while (true) {
                TarEntry nextEntry = tarInputStream.getNextEntry();
                if (nextEntry == null) {
                    break;
                }
                extractFile(FileUtils.getFileUtils(), null, file, tarInputStream, nextEntry.getName(), nextEntry.getModTime(), nextEntry.isDirectory(), mapper);
                z = false;
            }
            if (z && getFailOnEmptyArchive()) {
                throw new BuildException("archive '%s' is empty", str);
            }
            log("expand complete", 3);
            tarInputStream.close();
        } catch (Throwable th) {
            try {
                tarInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static final class UntarCompressionMethod extends EnumeratedAttribute {
        private static final String BZIP2 = "bzip2";
        private static final String GZIP = "gzip";
        private static final String NONE = "none";
        private static final String XZ = "xz";

        public UntarCompressionMethod() {
            setValue("none");
        }

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"none", "gzip", BZIP2, XZ};
        }

        public InputStream decompress(String str, InputStream inputStream) throws IOException, BuildException {
            String value = getValue();
            if ("gzip".equals(value)) {
                return new GZIPInputStream(inputStream);
            }
            if (XZ.equals(value)) {
                return newXZInputStream(inputStream);
            }
            if (!BZIP2.equals(value)) {
                return inputStream;
            }
            char[] cArr = {'B', Matrix.MATRIX_TYPE_ZERO};
            for (int i = 0; i < 2; i++) {
                if (inputStream.read() != cArr[i]) {
                    throw new BuildException("Invalid bz2 file." + str);
                }
            }
            return new CBZip2InputStream(inputStream);
        }

        private static InputStream newXZInputStream(InputStream inputStream) throws BuildException {
            try {
                return (InputStream) Class.forName("org.tukaani.xz.XZInputStream").asSubclass(InputStream.class).getConstructor(InputStream.class).newInstance(inputStream);
            } catch (ClassNotFoundException e) {
                throw new BuildException("xz decompression requires the XZ for Java library", e);
            } catch (IllegalAccessException e2) {
                e = e2;
                throw new BuildException("failed to create XZInputStream", e);
            } catch (InstantiationException e3) {
                e = e3;
                throw new BuildException("failed to create XZInputStream", e);
            } catch (NoSuchMethodException e4) {
                e = e4;
                throw new BuildException("failed to create XZInputStream", e);
            } catch (InvocationTargetException e5) {
                e = e5;
                throw new BuildException("failed to create XZInputStream", e);
            }
        }
    }
}
