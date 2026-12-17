package org.apache.tools.ant.taskdefs;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.ProjectHelper;
import org.apache.tools.ant.Task;

/* JADX INFO: loaded from: classes2.dex */
public class BindTargets extends Task {
    private String extensionPoint;
    private ProjectHelper.OnMissingExtensionPoint onMissingExtensionPoint;
    private final List<String> targets = new ArrayList();

    public void setExtensionPoint(String str) {
        this.extensionPoint = str;
    }

    public void setOnMissingExtensionPoint(String str) {
        try {
            this.onMissingExtensionPoint = ProjectHelper.OnMissingExtensionPoint.valueOf(str);
        } catch (IllegalArgumentException unused) {
            throw new BuildException("Invalid onMissingExtensionPoint: " + str);
        }
    }

    public void setOnMissingExtensionPoint(ProjectHelper.OnMissingExtensionPoint onMissingExtensionPoint) {
        this.onMissingExtensionPoint = onMissingExtensionPoint;
    }

    static /* synthetic */ boolean lambda$setTargets$0(String str) {
        return !str.isEmpty();
    }

    public void setTargets(String str) {
        Stream streamFilter = Stream.of((Object[]) str.split(",")).map(new Function() { // from class: org.apache.tools.ant.taskdefs.BindTargets$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((String) obj).trim();
            }
        }).filter(new Predicate() { // from class: org.apache.tools.ant.taskdefs.BindTargets$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return BindTargets.lambda$setTargets$0((String) obj);
            }
        });
        List<String> list = this.targets;
        Objects.requireNonNull(list);
        streamFilter.forEach(new BindTargets$$ExternalSyntheticLambda2(list));
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if (this.extensionPoint == null) {
            throw new BuildException("extensionPoint required", getLocation());
        }
        if (getOwningTarget() == null || !getOwningTarget().getName().isEmpty()) {
            throw new BuildException("bindtargets only allowed as a top-level task");
        }
        if (this.onMissingExtensionPoint == null) {
            this.onMissingExtensionPoint = ProjectHelper.OnMissingExtensionPoint.FAIL;
        }
        ProjectHelper projectHelper = (ProjectHelper) getProject().getReference("ant.projectHelper");
        Iterator<String> it = this.targets.iterator();
        while (it.hasNext()) {
            projectHelper.getExtensionStack().add(new String[]{this.extensionPoint, it.next(), this.onMissingExtensionPoint.name()});
        }
    }
}
