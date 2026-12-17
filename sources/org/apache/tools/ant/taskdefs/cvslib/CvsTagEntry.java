package org.apache.tools.ant.taskdefs.cvslib;

/* JADX INFO: loaded from: classes2.dex */
public class CvsTagEntry {
    private String filename;
    private String prevRevision;
    private String revision;

    public CvsTagEntry(String str) {
        this(str, null, null);
    }

    public CvsTagEntry(String str, String str2) {
        this(str, str2, null);
    }

    public CvsTagEntry(String str, String str2, String str3) {
        this.filename = str;
        this.revision = str2;
        this.prevRevision = str3;
    }

    public String getFile() {
        return this.filename;
    }

    public String getRevision() {
        return this.revision;
    }

    public String getPreviousRevision() {
        return this.prevRevision;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.filename);
        if (this.revision == null) {
            sb.append(" was removed");
            if (this.prevRevision != null) {
                sb.append("; previous revision was ").append(this.prevRevision);
            }
        } else if (this.prevRevision == null) {
            sb.append(" is new; current revision is ").append(this.revision);
        } else {
            sb.append(" has changed from ").append(this.prevRevision).append(" to ").append(this.revision);
        }
        return sb.toString();
    }
}
