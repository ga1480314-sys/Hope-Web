package org.apache.tools.ant.taskdefs;

import java.util.Collections;
import java.util.Enumeration;
import java.util.List;
import java.util.Vector;
import java.util.function.Function;
import java.util.stream.Collectors;
import kotlin.UByte$$ExternalSyntheticBackport0;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.util.JavaEnvUtils;

/* JADX INFO: loaded from: classes2.dex */
public class GenerateKey extends Task {
    protected String alias;
    protected String dname;
    protected DistinguishedName expandedDname;
    protected String keyalg;
    protected String keypass;
    protected int keysize;
    protected String keystore;
    protected String saname;
    protected String sigalg;
    protected String storepass;
    protected String storetype;
    protected int validity;
    protected boolean verbose;

    public static class DnameParam {
        private String name;
        private String value;

        public void setName(String str) {
            this.name = str;
        }

        public String getName() {
            return this.name;
        }

        public void setValue(String str) {
            this.value = str;
        }

        public String getValue() {
            return this.value;
        }

        public boolean isComplete() {
            return (this.name == null || this.value == null) ? false : true;
        }
    }

    public static class DistinguishedName {
        private List<DnameParam> params = new Vector();

        public Object createParam() {
            DnameParam dnameParam = new DnameParam();
            this.params.add(dnameParam);
            return dnameParam;
        }

        public Enumeration<DnameParam> getParams() {
            return Collections.enumeration(this.params);
        }

        /* JADX INFO: renamed from: lambda$toString$0$org-apache-tools-ant-taskdefs-GenerateKey$DistinguishedName, reason: not valid java name */
        /* synthetic */ String m2066lambda$toString$0$orgapachetoolsanttaskdefsGenerateKey$DistinguishedName(DnameParam dnameParam) {
            return encode(dnameParam.getName()) + "=" + encode(dnameParam.getValue());
        }

        public String toString() {
            return (String) this.params.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.GenerateKey$DistinguishedName$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return this.f$0.m2066lambda$toString$0$orgapachetoolsanttaskdefsGenerateKey$DistinguishedName((GenerateKey.DnameParam) obj);
                }
            }).collect(Collectors.joining(", "));
        }

        public String encode(String str) {
            return UByte$$ExternalSyntheticBackport0.m("\\,", str.split(","));
        }
    }

    public DistinguishedName createDname() throws BuildException {
        if (this.expandedDname != null) {
            throw new BuildException("DName sub-element can only be specified once.");
        }
        if (this.dname != null) {
            throw new BuildException("It is not possible to specify dname  both as attribute and element.");
        }
        DistinguishedName distinguishedName = new DistinguishedName();
        this.expandedDname = distinguishedName;
        return distinguishedName;
    }

    public void setDname(String str) {
        if (this.expandedDname != null) {
            throw new BuildException("It is not possible to specify dname  both as attribute and element.");
        }
        this.dname = str;
    }

    public void setSaname(String str) {
        this.saname = str;
    }

    public void setAlias(String str) {
        this.alias = str;
    }

    public void setKeystore(String str) {
        this.keystore = str;
    }

    public void setStorepass(String str) {
        this.storepass = str;
    }

    public void setStoretype(String str) {
        this.storetype = str;
    }

    public void setKeypass(String str) {
        this.keypass = str;
    }

    public void setSigalg(String str) {
        this.sigalg = str;
    }

    public void setKeyalg(String str) {
        this.keyalg = str;
    }

    public void setKeysize(String str) throws BuildException {
        try {
            this.keysize = Integer.parseInt(str);
        } catch (NumberFormatException unused) {
            throw new BuildException("KeySize attribute should be a integer");
        }
    }

    public void setValidity(String str) throws BuildException {
        try {
            this.validity = Integer.parseInt(str);
        } catch (NumberFormatException unused) {
            throw new BuildException("Validity attribute should be a integer");
        }
    }

    public void setVerbose(boolean z) {
        this.verbose = z;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if (this.alias == null) {
            throw new BuildException(SignJar.ERROR_NO_ALIAS);
        }
        if (this.storepass == null) {
            throw new BuildException(SignJar.ERROR_NO_STOREPASS);
        }
        if (this.dname == null && this.expandedDname == null) {
            throw new BuildException("dname must be set");
        }
        StringBuilder sb = new StringBuilder("-genkey ");
        if (this.verbose) {
            sb.append("-v ");
        }
        sb.append("-alias \"");
        sb.append(this.alias);
        sb.append("\" ");
        if (this.dname != null) {
            sb.append("-dname \"");
            sb.append(this.dname);
            sb.append("\" ");
        }
        if (this.expandedDname != null) {
            sb.append("-dname \"");
            sb.append(this.expandedDname);
            sb.append("\" ");
        }
        if (this.keystore != null) {
            sb.append("-keystore \"");
            sb.append(this.keystore);
            sb.append("\" ");
        }
        if (this.storepass != null) {
            sb.append("-storepass \"");
            sb.append(this.storepass);
            sb.append("\" ");
        }
        if (this.storetype != null) {
            sb.append("-storetype \"");
            sb.append(this.storetype);
            sb.append("\" ");
        }
        sb.append("-keypass \"");
        String str = this.keypass;
        if (str != null) {
            sb.append(str);
        } else {
            sb.append(this.storepass);
        }
        sb.append("\" ");
        if (this.sigalg != null) {
            sb.append("-sigalg \"");
            sb.append(this.sigalg);
            sb.append("\" ");
        }
        if (this.keyalg != null) {
            sb.append("-keyalg \"");
            sb.append(this.keyalg);
            sb.append("\" ");
        }
        if (this.keysize > 0) {
            sb.append("-keysize \"");
            sb.append(this.keysize);
            sb.append("\" ");
        }
        if (this.validity > 0) {
            sb.append("-validity \"");
            sb.append(this.validity);
            sb.append("\" ");
        }
        if (this.saname != null) {
            sb.append("-ext \"san=");
            sb.append(this.saname);
            sb.append("\" ");
        }
        log("Generating Key for " + this.alias);
        ExecTask execTask = new ExecTask(this);
        execTask.setExecutable(JavaEnvUtils.getJdkExecutable("keytool"));
        execTask.createArg().setLine(sb.toString());
        execTask.setFailonerror(true);
        execTask.setTaskName(getTaskName());
        execTask.execute();
    }
}
