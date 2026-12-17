package org.apache.tools.ant.taskdefs;

import java.io.File;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.taskdefs.condition.Os;
import org.apache.tools.ant.types.Commandline;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.PatternSet;

/* JADX INFO: loaded from: classes2.dex */
public class Chmod extends ExecuteOn {
    private FileSet defaultSet = new FileSet();
    private boolean defaultSetDefined = false;
    private boolean havePerm = false;

    public Chmod() {
        super.setExecutable("chmod");
        super.setParallel(true);
        super.setSkipEmptyFilesets(true);
    }

    @Override // org.apache.tools.ant.ProjectComponent
    public void setProject(Project project) {
        super.setProject(project);
        this.defaultSet.setProject(project);
    }

    public void setFile(File file) {
        FileSet fileSet = new FileSet();
        fileSet.setFile(file);
        addFileset(fileSet);
    }

    @Override // org.apache.tools.ant.taskdefs.ExecTask
    public void setDir(File file) {
        this.defaultSet.setDir(file);
    }

    public void setPerm(String str) {
        createArg().setValue(str);
        this.havePerm = true;
    }

    public PatternSet.NameEntry createInclude() {
        this.defaultSetDefined = true;
        return this.defaultSet.createInclude();
    }

    public PatternSet.NameEntry createExclude() {
        this.defaultSetDefined = true;
        return this.defaultSet.createExclude();
    }

    public PatternSet createPatternSet() {
        this.defaultSetDefined = true;
        return this.defaultSet.createPatternSet();
    }

    public void setIncludes(String str) {
        this.defaultSetDefined = true;
        this.defaultSet.setIncludes(str);
    }

    public void setExcludes(String str) {
        this.defaultSetDefined = true;
        this.defaultSet.setExcludes(str);
    }

    public void setDefaultexcludes(boolean z) {
        this.defaultSetDefined = true;
        this.defaultSet.setDefaultexcludes(z);
    }

    @Override // org.apache.tools.ant.taskdefs.ExecuteOn, org.apache.tools.ant.taskdefs.ExecTask
    protected void checkConfiguration() {
        if (!this.havePerm) {
            throw new BuildException("Required attribute perm not set in chmod", getLocation());
        }
        if (this.defaultSetDefined && this.defaultSet.getDir(getProject()) != null) {
            addFileset(this.defaultSet);
        }
        super.checkConfiguration();
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0048 */
    @Override // org.apache.tools.ant.taskdefs.ExecTask, org.apache.tools.ant.Task
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public void execute() throws org.apache.tools.ant.BuildException {
        /*
            r6 = this;
            java.lang.String r0 = "Execute failed: "
            boolean r1 = r6.defaultSetDefined
            if (r1 != 0) goto L66
            org.apache.tools.ant.types.FileSet r1 = r6.defaultSet
            org.apache.tools.ant.Project r2 = r6.getProject()
            java.io.File r1 = r1.getDir(r2)
            if (r1 != 0) goto L13
            goto L66
        L13:
            boolean r1 = r6.isValidOs()
            if (r1 == 0) goto L80
            org.apache.tools.ant.taskdefs.Execute r1 = r6.prepareExec()
            org.apache.tools.ant.types.Commandline r2 = r6.cmdl
            java.lang.Object r2 = r2.clone()
            org.apache.tools.ant.types.Commandline r2 = (org.apache.tools.ant.types.Commandline) r2
            org.apache.tools.ant.types.Commandline$Argument r3 = r2.createArgument()
            org.apache.tools.ant.types.FileSet r4 = r6.defaultSet
            org.apache.tools.ant.Project r5 = r6.getProject()
            java.io.File r4 = r4.getDir(r5)
            java.lang.String r4 = r4.getPath()
            r3.setValue(r4)
            java.lang.String[] r2 = r2.getCommandline()     // Catch: java.lang.Throwable -> L48 java.io.IOException -> L4a
            r1.setCommandline(r2)     // Catch: java.lang.Throwable -> L48 java.io.IOException -> L4a
            r6.runExecute(r1)     // Catch: java.lang.Throwable -> L48 java.io.IOException -> L4a
            r6.logFlush()
            goto L80
        L48:
            r0 = move-exception
            goto L62
        L4a:
            r1 = move-exception
            org.apache.tools.ant.BuildException r2 = new org.apache.tools.ant.BuildException     // Catch: java.lang.Throwable -> L48
            java.lang.StringBuilder r3 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L48
            r3.<init>(r0)     // Catch: java.lang.Throwable -> L48
            java.lang.StringBuilder r0 = r3.append(r1)     // Catch: java.lang.Throwable -> L48
            java.lang.String r0 = r0.toString()     // Catch: java.lang.Throwable -> L48
            org.apache.tools.ant.Location r3 = r6.getLocation()     // Catch: java.lang.Throwable -> L48
            r2.<init>(r0, r1, r3)     // Catch: java.lang.Throwable -> L48
            throw r2     // Catch: java.lang.Throwable -> L48
        L62:
            r6.logFlush()
            throw r0
        L66:
            super.execute()     // Catch: java.lang.Throwable -> L81
            boolean r0 = r6.defaultSetDefined
            if (r0 == 0) goto L80
            org.apache.tools.ant.types.FileSet r0 = r6.defaultSet
            org.apache.tools.ant.Project r1 = r6.getProject()
            java.io.File r0 = r0.getDir(r1)
            if (r0 == 0) goto L80
            java.util.Vector<org.apache.tools.ant.types.AbstractFileSet> r0 = r6.filesets
            org.apache.tools.ant.types.FileSet r1 = r6.defaultSet
            r0.removeElement(r1)
        L80:
            return
        L81:
            r0 = move-exception
            boolean r1 = r6.defaultSetDefined
            if (r1 == 0) goto L99
            org.apache.tools.ant.types.FileSet r1 = r6.defaultSet
            org.apache.tools.ant.Project r2 = r6.getProject()
            java.io.File r1 = r1.getDir(r2)
            if (r1 == 0) goto L99
            java.util.Vector<org.apache.tools.ant.types.AbstractFileSet> r1 = r6.filesets
            org.apache.tools.ant.types.FileSet r2 = r6.defaultSet
            r1.removeElement(r2)
        L99:
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: org.apache.tools.ant.taskdefs.Chmod.execute():void");
    }

    @Override // org.apache.tools.ant.taskdefs.ExecTask
    public void setExecutable(String str) {
        throw new BuildException(getTaskType() + " doesn't support the executable attribute", getLocation());
    }

    @Override // org.apache.tools.ant.taskdefs.ExecTask
    public void setCommand(Commandline commandline) {
        throw new BuildException(getTaskType() + " doesn't support the command attribute", getLocation());
    }

    @Override // org.apache.tools.ant.taskdefs.ExecuteOn
    public void setSkipEmptyFilesets(boolean z) {
        throw new BuildException(getTaskType() + " doesn't support the skipemptyfileset attribute", getLocation());
    }

    @Override // org.apache.tools.ant.taskdefs.ExecuteOn
    public void setAddsourcefile(boolean z) {
        throw new BuildException(getTaskType() + " doesn't support the addsourcefile attribute", getLocation());
    }

    @Override // org.apache.tools.ant.taskdefs.ExecTask
    protected boolean isValidOs() {
        return (getOs() == null && getOsFamily() == null) ? Os.isFamily(Os.FAMILY_UNIX) : super.isValidOs();
    }
}
