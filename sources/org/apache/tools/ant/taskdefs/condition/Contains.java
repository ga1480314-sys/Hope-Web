package org.apache.tools.ant.taskdefs.condition;

import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class Contains implements Condition {
    private boolean caseSensitive = true;
    private String string;
    private String subString;

    public void setString(String str) {
        this.string = str;
    }

    public void setSubstring(String str) {
        this.subString = str;
    }

    public void setCasesensitive(boolean z) {
        this.caseSensitive = z;
    }

    @Override // org.apache.tools.ant.taskdefs.condition.Condition
    public boolean eval() throws BuildException {
        String str;
        String str2 = this.string;
        if (str2 == null || (str = this.subString) == null) {
            throw new BuildException("both string and substring are required in contains");
        }
        if (this.caseSensitive) {
            return str2.contains(str);
        }
        return str2.toLowerCase().contains(this.subString.toLowerCase());
    }
}
