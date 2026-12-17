package org.apache.tools.ant.taskdefs.condition;

import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.util.DeweyDecimal;
import org.apache.tools.ant.util.JavaEnvUtils;

/* JADX INFO: loaded from: classes2.dex */
public class JavaVersion implements Condition {
    private String atMost = null;
    private String atLeast = null;
    private String exactly = null;

    @Override // org.apache.tools.ant.taskdefs.condition.Condition
    public boolean eval() throws BuildException {
        validate();
        DeweyDecimal parsedJavaVersion = JavaEnvUtils.getParsedJavaVersion();
        if (this.atLeast != null) {
            return parsedJavaVersion.isGreaterThanOrEqual(new DeweyDecimal(this.atLeast));
        }
        if (this.exactly != null) {
            return parsedJavaVersion.isEqual(new DeweyDecimal(this.exactly));
        }
        if (this.atMost != null) {
            return parsedJavaVersion.isLessThanOrEqual(new DeweyDecimal(this.atMost));
        }
        return false;
    }

    private void validate() throws BuildException {
        String str = this.atLeast;
        if (str != null && this.exactly != null && this.atMost != null) {
            throw new BuildException("Only one of atleast or atmost or exactly may be set.");
        }
        if (str == null && this.exactly == null && this.atMost == null) {
            throw new BuildException("One of atleast or atmost or exactly must be set.");
        }
        if (str != null) {
            try {
                new DeweyDecimal(this.atLeast);
            } catch (NumberFormatException unused) {
                throw new BuildException("The 'atleast' attribute is not a Dewey Decimal eg 1.1.0 : " + this.atLeast);
            }
        } else if (this.atMost != null) {
            try {
                new DeweyDecimal(this.atMost);
            } catch (NumberFormatException unused2) {
                throw new BuildException("The 'atmost' attribute is not a Dewey Decimal eg 1.1.0 : " + this.atMost);
            }
        } else {
            try {
                new DeweyDecimal(this.exactly);
            } catch (NumberFormatException unused3) {
                throw new BuildException("The 'exactly' attribute is not a Dewey Decimal eg 1.1.0 : " + this.exactly);
            }
        }
    }

    public String getAtLeast() {
        return this.atLeast;
    }

    public void setAtLeast(String str) {
        this.atLeast = str;
    }

    public String getAtMost() {
        return this.atMost;
    }

    public void setAtMost(String str) {
        this.atMost = str;
    }

    public String getExactly() {
        return this.exactly;
    }

    public void setExactly(String str) {
        this.exactly = str;
    }
}
