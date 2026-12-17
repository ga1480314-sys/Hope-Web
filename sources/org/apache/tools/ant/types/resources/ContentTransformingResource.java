package org.apache.tools.ant.types.resources;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.ResourceCollection;

/* JADX INFO: loaded from: classes2.dex */
public abstract class ContentTransformingResource extends ResourceDecorator {
    private static final int BUFFER_SIZE = 8192;

    protected boolean isAppendSupported() {
        return false;
    }

    protected abstract InputStream wrapStream(InputStream inputStream) throws IOException;

    protected abstract OutputStream wrapStream(OutputStream outputStream) throws IOException;

    protected ContentTransformingResource() {
    }

    protected ContentTransformingResource(ResourceCollection resourceCollection) {
        super(resourceCollection);
    }

    @Override // org.apache.tools.ant.types.resources.ResourceDecorator, org.apache.tools.ant.types.Resource
    public long getSize() {
        if (!isExists()) {
            return 0L;
        }
        try {
            InputStream inputStream = getInputStream();
            try {
                byte[] bArr = new byte[8192];
                int i = 0;
                while (true) {
                    int i2 = inputStream.read(bArr, 0, 8192);
                    if (i2 <= 0) {
                        break;
                    }
                    i += i2;
                }
                long j = i;
                if (inputStream != null) {
                    inputStream.close();
                }
                return j;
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
            throw new BuildException("caught exception while reading " + getName(), e);
        }
    }

    @Override // org.apache.tools.ant.types.resources.ResourceDecorator, org.apache.tools.ant.types.Resource
    public InputStream getInputStream() throws IOException {
        InputStream inputStream = getResource().getInputStream();
        return inputStream != null ? wrapStream(inputStream) : inputStream;
    }

    @Override // org.apache.tools.ant.types.resources.ResourceDecorator, org.apache.tools.ant.types.Resource
    public OutputStream getOutputStream() throws IOException {
        OutputStream outputStream = getResource().getOutputStream();
        return outputStream != null ? wrapStream(outputStream) : outputStream;
    }

    @Override // org.apache.tools.ant.types.resources.ResourceDecorator, org.apache.tools.ant.types.Resource
    public <T> T as(Class<T> cls) {
        final Appendable appendable;
        if (Appendable.class.isAssignableFrom(cls)) {
            if (!isAppendSupported() || (appendable = (Appendable) getResource().as(Appendable.class)) == null) {
                return null;
            }
            return cls.cast(new Appendable() { // from class: org.apache.tools.ant.types.resources.ContentTransformingResource$$ExternalSyntheticLambda0
                @Override // org.apache.tools.ant.types.resources.Appendable
                public final OutputStream getAppendOutputStream() {
                    return this.f$0.m2138lambda$as$0$orgapachetoolsanttypesresourcesContentTransformingResource(appendable);
                }
            });
        }
        if (FileProvider.class.isAssignableFrom(cls)) {
            return null;
        }
        return (T) getResource().as(cls);
    }

    /* JADX INFO: renamed from: lambda$as$0$org-apache-tools-ant-types-resources-ContentTransformingResource, reason: not valid java name */
    /* synthetic */ OutputStream m2138lambda$as$0$orgapachetoolsanttypesresourcesContentTransformingResource(Appendable appendable) throws IOException {
        OutputStream appendOutputStream = appendable.getAppendOutputStream();
        if (appendOutputStream == null) {
            return null;
        }
        return wrapStream(appendOutputStream);
    }
}
