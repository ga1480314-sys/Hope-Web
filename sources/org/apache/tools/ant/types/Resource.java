package org.apache.tools.ant.types;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.math.BigInteger;
import java.util.Collections;
import java.util.Iterator;
import java.util.Optional;
import kotlin.text.Typography;
import org.apache.tools.ant.types.resources.FileProvider;

/* JADX INFO: loaded from: classes2.dex */
public class Resource extends DataType implements Comparable<Resource>, ResourceCollection {
    protected static final int MAGIC = getMagicNumber("Resource".getBytes());
    private static final int NULL_NAME = getMagicNumber("null name".getBytes());
    public static final long UNKNOWN_DATETIME = 0;
    public static final long UNKNOWN_SIZE = -1;
    private Boolean directory;
    private Boolean exists;
    private Long lastmodified;
    private String name;
    private Long size;

    protected static int getMagicNumber(byte[] bArr) {
        return new BigInteger(bArr).intValue();
    }

    public Resource() {
        this.name = null;
        this.exists = null;
        this.lastmodified = null;
        this.directory = null;
        this.size = null;
    }

    public Resource(String str) {
        this(str, false, 0L, false);
    }

    public Resource(String str, boolean z, long j) {
        this(str, z, j, false);
    }

    public Resource(String str, boolean z, long j, boolean z2) {
        this(str, z, j, z2, -1L);
    }

    public Resource(String str, boolean z, long j, boolean z2, long j2) {
        this.exists = null;
        this.lastmodified = null;
        this.directory = null;
        this.size = null;
        this.name = str;
        setName(str);
        setExists(z);
        setLastModified(j);
        setDirectory(z2);
        setSize(j2);
    }

    public String getName() {
        return isReference() ? getRef().getName() : this.name;
    }

    public void setName(String str) {
        checkAttributesAllowed();
        this.name = str;
    }

    public boolean isExists() {
        if (isReference()) {
            return getRef().isExists();
        }
        Boolean bool = this.exists;
        return bool == null || bool.booleanValue();
    }

    public void setExists(boolean z) {
        checkAttributesAllowed();
        this.exists = z ? Boolean.TRUE : Boolean.FALSE;
    }

    public long getLastModified() {
        Long l;
        if (isReference()) {
            return getRef().getLastModified();
        }
        if (!isExists() || (l = this.lastmodified) == null) {
            return 0L;
        }
        long jLongValue = l.longValue();
        if (jLongValue < 0) {
            return 0L;
        }
        return jLongValue;
    }

    public void setLastModified(long j) {
        checkAttributesAllowed();
        this.lastmodified = Long.valueOf(j);
    }

    public boolean isDirectory() {
        if (isReference()) {
            return getRef().isDirectory();
        }
        Boolean bool = this.directory;
        return bool != null && bool.booleanValue();
    }

    public void setDirectory(boolean z) {
        checkAttributesAllowed();
        this.directory = z ? Boolean.TRUE : Boolean.FALSE;
    }

    public void setSize(long j) {
        checkAttributesAllowed();
        if (j <= -1) {
            j = -1;
        }
        this.size = Long.valueOf(j);
    }

    public long getSize() {
        if (isReference()) {
            return getRef().getSize();
        }
        if (!isExists()) {
            return 0L;
        }
        Long l = this.size;
        if (l != null) {
            return l.longValue();
        }
        return -1L;
    }

    @Override // org.apache.tools.ant.types.DataType, org.apache.tools.ant.ProjectComponent
    public Object clone() {
        try {
            return super.clone();
        } catch (CloneNotSupportedException unused) {
            throw new UnsupportedOperationException("CloneNotSupportedException for a Resource caught. Derived classes must support cloning.");
        }
    }

    @Override // java.lang.Comparable
    public int compareTo(Resource resource) {
        if (isReference()) {
            return getRef().compareTo(resource);
        }
        return getName().compareTo(resource.getName());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (isReference()) {
            return getRef().equals(obj);
        }
        return obj != null && obj.getClass().equals(getClass()) && compareTo((Resource) obj) == 0;
    }

    public int hashCode() {
        if (isReference()) {
            return getRef().hashCode();
        }
        String name = getName();
        return MAGIC * (name == null ? NULL_NAME : name.hashCode());
    }

    public InputStream getInputStream() throws IOException {
        if (isReference()) {
            return getRef().getInputStream();
        }
        throw new UnsupportedOperationException();
    }

    public OutputStream getOutputStream() throws IOException {
        if (isReference()) {
            return getRef().getOutputStream();
        }
        throw new UnsupportedOperationException();
    }

    @Override // java.lang.Iterable
    public Iterator<Resource> iterator() {
        return isReference() ? getRef().iterator() : Collections.singleton(this).iterator();
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public int size() {
        if (isReference()) {
            return getRef().size();
        }
        return 1;
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public boolean isFilesystemOnly() {
        return (isReference() && getRef().isFilesystemOnly()) || as(FileProvider.class) != null;
    }

    @Override // org.apache.tools.ant.types.DataType
    public String toString() {
        if (isReference()) {
            return getRef().toString();
        }
        String name = getName();
        return name == null ? "(anonymous)" : name;
    }

    public final String toLongString() {
        return isReference() ? getRef().toLongString() : getDataTypeName() + " \"" + toString() + Typography.quote;
    }

    @Override // org.apache.tools.ant.types.DataType
    public void setRefid(Reference reference) {
        if (this.name != null || this.exists != null || this.lastmodified != null || this.directory != null || this.size != null) {
            throw tooManyAttributes();
        }
        super.setRefid(reference);
    }

    public <T> T as(Class<T> cls) {
        if (cls.isAssignableFrom(getClass())) {
            return cls.cast(this);
        }
        return null;
    }

    public <T> Optional<T> asOptional(Class<T> cls) {
        return Optional.ofNullable(as(cls));
    }

    protected Resource getRef() {
        return (Resource) getCheckedRef(Resource.class);
    }
}
