package org.apache.tools.ant.taskdefs;

import java.util.Arrays;
import java.util.function.Function;
import java.util.stream.Collectors;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.Task;

/* JADX INFO: loaded from: classes2.dex */
public class DefaultExcludes extends Task {
    private String add = "";
    private String remove = "";
    private boolean defaultrequested = false;
    private boolean echo = false;
    private int logLevel = 1;

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if (!this.defaultrequested && this.add.isEmpty() && this.remove.isEmpty() && !this.echo) {
            throw new BuildException("<defaultexcludes> task must set at least one attribute (echo=\"false\" doesn't count since that is the default");
        }
        if (this.defaultrequested) {
            DirectoryScanner.resetDefaultExcludes();
        }
        if (!this.add.isEmpty()) {
            DirectoryScanner.addDefaultExclude(this.add);
        }
        if (!this.remove.isEmpty()) {
            DirectoryScanner.removeDefaultExclude(this.remove);
        }
        if (this.echo) {
            log((String) Arrays.stream(DirectoryScanner.getDefaultExcludes()).map(new Function() { // from class: org.apache.tools.ant.taskdefs.DefaultExcludes$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return String.format("  %s%n", (String) obj);
                }
            }).collect(Collectors.joining("", "Current Default Excludes:%n", "")), this.logLevel);
        }
    }

    public void setDefault(boolean z) {
        this.defaultrequested = z;
    }

    public void setAdd(String str) {
        this.add = str;
    }

    public void setRemove(String str) {
        this.remove = str;
    }

    public void setEcho(boolean z) {
        this.echo = z;
    }
}
