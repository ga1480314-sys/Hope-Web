package org.apache.tools.ant.taskdefs.cvslib;

import java.io.ByteArrayOutputStream;
import java.util.StringTokenizer;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.taskdefs.AbstractCvsTask;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class CvsVersion extends AbstractCvsTask {
    static final long MULTIPLY = 100;
    static final long VERSION_1_11_2 = 11102;
    private String clientVersion;
    private String clientVersionProperty;
    private String serverVersion;
    private String serverVersionProperty;

    public String getClientVersion() {
        return this.clientVersion;
    }

    public String getServerVersion() {
        return this.serverVersion;
    }

    public void setClientVersionProperty(String str) {
        this.clientVersionProperty = str;
    }

    public void setServerVersionProperty(String str) {
        this.serverVersionProperty = str;
    }

    public boolean supportsCvsLogWithSOption() {
        if (this.serverVersion == null) {
            return false;
        }
        StringTokenizer stringTokenizer = new StringTokenizer(this.serverVersion, BranchConfig.LOCAL_REPOSITORY);
        long j = 10000;
        long j2 = 0;
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            int i = 0;
            while (i < strNextToken.length() && Character.isDigit(strNextToken.charAt(i))) {
                i++;
            }
            j2 += Long.parseLong(strNextToken.substring(0, i)) * j;
            if (j == 1) {
                break;
            }
            j /= MULTIPLY;
        }
        return j2 >= VERSION_1_11_2;
    }

    @Override // org.apache.tools.ant.taskdefs.AbstractCvsTask, org.apache.tools.ant.Task
    public void execute() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        setOutputStream(byteArrayOutputStream);
        setErrorStream(new ByteArrayOutputStream());
        setCommand("version");
        super.execute();
        String string = byteArrayOutputStream.toString();
        log("Received version response \"" + string + "\"", 4);
        StringTokenizer stringTokenizer = new StringTokenizer(string);
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        String strNextToken = null;
        String str = null;
        while (true) {
            if (!z && !stringTokenizer.hasMoreTokens()) {
                break;
            }
            String strNextToken2 = z ? strNextToken : stringTokenizer.nextToken();
            if ("Client:".equals(strNextToken2)) {
                z2 = true;
            } else if ("Server:".equals(strNextToken2)) {
                z3 = true;
            } else if (strNextToken2.startsWith("(CVS") && strNextToken2.endsWith(")")) {
                str = strNextToken2.length() == 5 ? "" : StringUtils.SPACE + strNextToken2;
            }
            if (z2 || z3 || str == null || strNextToken != null || !stringTokenizer.hasMoreTokens()) {
                if (z2 && str != null) {
                    if (stringTokenizer.hasMoreTokens()) {
                        this.clientVersion = stringTokenizer.nextToken() + str;
                    }
                    z = false;
                    z2 = false;
                } else if (z3 && str != null) {
                    if (stringTokenizer.hasMoreTokens()) {
                        this.serverVersion = stringTokenizer.nextToken() + str;
                    }
                    z = false;
                    z3 = false;
                } else if (!"(client/server)".equals(strNextToken2) || str == null || strNextToken == null || z2 || z3) {
                    z = false;
                } else {
                    String str2 = strNextToken + str;
                    this.serverVersion = str2;
                    this.clientVersion = str2;
                    z = false;
                    strNextToken = null;
                    str = null;
                    z2 = true;
                    z3 = true;
                }
                str = null;
            } else {
                strNextToken = stringTokenizer.nextToken();
                z = true;
            }
        }
        if (this.clientVersionProperty != null) {
            getProject().setNewProperty(this.clientVersionProperty, this.clientVersion);
        }
        if (this.serverVersionProperty != null) {
            getProject().setNewProperty(this.serverVersionProperty, this.serverVersion);
        }
    }
}
