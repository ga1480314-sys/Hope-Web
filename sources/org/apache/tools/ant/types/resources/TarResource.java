package org.apache.tools.ant.types.resources;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.tar.TarConstants;
import org.apache.tools.tar.TarEntry;
import org.apache.tools.tar.TarInputStream;

/* JADX INFO: loaded from: classes2.dex */
public class TarResource extends ArchiveResource {
    private long gid;
    private String groupName;
    private byte linkFlag;
    private String linkName;
    private long uid;
    private String userName;

    public TarResource() {
        this.userName = "";
        this.groupName = "";
        this.linkFlag = TarConstants.LF_NORMAL;
        this.linkName = "";
    }

    public TarResource(File file, TarEntry tarEntry) {
        super(file, true);
        this.userName = "";
        this.groupName = "";
        this.linkFlag = TarConstants.LF_NORMAL;
        this.linkName = "";
        setEntry(tarEntry);
    }

    public TarResource(Resource resource, TarEntry tarEntry) {
        super(resource, true);
        this.userName = "";
        this.groupName = "";
        this.linkFlag = TarConstants.LF_NORMAL;
        this.linkName = "";
        setEntry(tarEntry);
    }

    @Override // org.apache.tools.ant.types.Resource
    public InputStream getInputStream() throws IOException {
        TarEntry nextEntry;
        if (isReference()) {
            return getRef().getInputStream();
        }
        TarInputStream tarInputStream = new TarInputStream(getArchive().getInputStream());
        do {
            nextEntry = tarInputStream.getNextEntry();
            if (nextEntry == null) {
                FileUtils.close((InputStream) tarInputStream);
                throw new BuildException("no entry " + getName() + " in " + getArchive());
            }
        } while (!nextEntry.getName().equals(getName()));
        return tarInputStream;
    }

    @Override // org.apache.tools.ant.types.Resource
    public OutputStream getOutputStream() throws IOException {
        if (isReference()) {
            return getRef().getOutputStream();
        }
        throw new UnsupportedOperationException("Use the tar task for tar output.");
    }

    public String getUserName() {
        if (isReference()) {
            return getRef().getUserName();
        }
        checkEntry();
        return this.userName;
    }

    public String getGroup() {
        if (isReference()) {
            return getRef().getGroup();
        }
        checkEntry();
        return this.groupName;
    }

    public long getLongUid() {
        if (isReference()) {
            return getRef().getLongUid();
        }
        checkEntry();
        return this.uid;
    }

    @Deprecated
    public int getUid() {
        return (int) getLongUid();
    }

    public long getLongGid() {
        if (isReference()) {
            return getRef().getLongGid();
        }
        checkEntry();
        return this.gid;
    }

    @Deprecated
    public int getGid() {
        return (int) getLongGid();
    }

    public String getLinkName() {
        return this.linkName;
    }

    public byte getLinkFlag() {
        return this.linkFlag;
    }

    @Override // org.apache.tools.ant.types.resources.ArchiveResource
    protected void fetchEntry() {
        TarEntry nextEntry;
        try {
            TarInputStream tarInputStream = new TarInputStream(getArchive().getInputStream());
            do {
                try {
                    nextEntry = tarInputStream.getNextEntry();
                    if (nextEntry == null) {
                        tarInputStream.close();
                        setEntry(null);
                        return;
                    }
                } catch (Throwable th) {
                    try {
                        tarInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
                log(e.getMessage(), 4);
                throw new BuildException(e);
            } while (!nextEntry.getName().equals(getName()));
            setEntry(nextEntry);
            tarInputStream.close();
        } catch (IOException e) {
            log(e.getMessage(), 4);
            throw new BuildException(e);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.apache.tools.ant.types.resources.ArchiveResource, org.apache.tools.ant.types.Resource
    public TarResource getRef() {
        return (TarResource) getCheckedRef(TarResource.class);
    }

    private void setEntry(TarEntry tarEntry) {
        if (tarEntry == null) {
            setExists(false);
            return;
        }
        setName(tarEntry.getName());
        setExists(true);
        setLastModified(tarEntry.getModTime().getTime());
        setDirectory(tarEntry.isDirectory());
        setSize(tarEntry.getSize());
        setMode(tarEntry.getMode());
        this.userName = tarEntry.getUserName();
        this.groupName = tarEntry.getGroupName();
        this.uid = tarEntry.getLongUserId();
        this.gid = tarEntry.getLongGroupId();
        this.linkName = tarEntry.getLinkName();
        this.linkFlag = tarEntry.getLinkFlag();
    }
}
