package org.apache.tools.ant.types.selectors;

import java.io.File;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.DataType;

/* JADX INFO: loaded from: classes2.dex */
public abstract class BaseSelector extends DataType implements FileSelector {
    private Throwable cause;
    private String errmsg = null;

    public abstract boolean isSelected(File file, String str, File file2);

    public void setError(String str) {
        if (this.errmsg == null) {
            this.errmsg = str;
        }
    }

    public void setError(String str, Throwable th) {
        if (this.errmsg == null) {
            this.errmsg = str;
            this.cause = th;
        }
    }

    public String getError() {
        return this.errmsg;
    }

    public void verifySettings() {
        if (isReference()) {
            getRef().verifySettings();
        }
    }

    public void validate() {
        if (getError() == null) {
            verifySettings();
        }
        if (getError() != null) {
            throw new BuildException(this.errmsg, this.cause);
        }
        if (isReference()) {
            return;
        }
        dieOnCircularReference();
    }

    private BaseSelector getRef() {
        return (BaseSelector) getCheckedRef(BaseSelector.class);
    }
}
