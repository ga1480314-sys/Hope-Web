package org.apache.tools.ant.filters;

import java.io.IOException;
import java.io.Reader;
import java.lang.reflect.InvocationTargetException;
import java.nio.charset.StandardCharsets;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public final class ClassConstants extends BaseFilterReader implements ChainableReader {
    private static final String JAVA_CLASS_HELPER = "org.apache.tools.ant.filters.util.JavaClassHelper";
    private String queuedData;

    public ClassConstants() {
        this.queuedData = null;
    }

    public ClassConstants(Reader reader) {
        super(reader);
        this.queuedData = null;
    }

    @Override // java.io.FilterReader, java.io.Reader
    public int read() throws IOException {
        String str = this.queuedData;
        if (str != null && str.isEmpty()) {
            this.queuedData = null;
        }
        String str2 = this.queuedData;
        if (str2 == null) {
            String fully = readFully();
            if (fully != null && !fully.isEmpty()) {
                byte[] bytes = fully.getBytes(StandardCharsets.ISO_8859_1);
                try {
                    Class<?> cls = Class.forName(JAVA_CLASS_HELPER);
                    if (cls != null) {
                        StringBuffer stringBuffer = (StringBuffer) cls.getMethod("getConstants", byte[].class).invoke(null, bytes);
                        if (stringBuffer.length() > 0) {
                            this.queuedData = stringBuffer.toString();
                            return read();
                        }
                    }
                } catch (RuntimeException e) {
                    throw e;
                } catch (InvocationTargetException e2) {
                    Throwable targetException = e2.getTargetException();
                    if (targetException instanceof NoClassDefFoundError) {
                        throw ((NoClassDefFoundError) targetException);
                    }
                    if (targetException instanceof RuntimeException) {
                        throw ((RuntimeException) targetException);
                    }
                    throw new BuildException(targetException);
                } catch (Exception e3) {
                    throw new BuildException(e3);
                } catch (NoClassDefFoundError e4) {
                    throw e4;
                }
            }
            return -1;
        }
        char cCharAt = str2.charAt(0);
        String strSubstring = this.queuedData.substring(1);
        this.queuedData = strSubstring;
        if (!strSubstring.isEmpty()) {
            return cCharAt;
        }
        this.queuedData = null;
        return cCharAt;
    }

    @Override // org.apache.tools.ant.filters.ChainableReader
    public Reader chain(Reader reader) {
        return new ClassConstants(reader);
    }
}
