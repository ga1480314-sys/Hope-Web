package org.apache.tools.ant;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class TaskConfigurationChecker {
    private List<String> errors = new ArrayList();
    private final Task task;

    public TaskConfigurationChecker(Task task) {
        this.task = task;
    }

    public void assertConfig(boolean z, String str) {
        if (z) {
            return;
        }
        this.errors.add(str);
    }

    public void fail(String str) {
        this.errors.add(str);
    }

    public void checkErrors() throws BuildException {
        if (this.errors.isEmpty()) {
            return;
        }
        StringBuilder sb = new StringBuilder(String.format("Configuration error on <%s>:%n", this.task.getTaskName()));
        Iterator<String> it = this.errors.iterator();
        while (it.hasNext()) {
            sb.append(String.format("- %s%n", it.next()));
        }
        throw new BuildException(sb.toString(), this.task.getLocation());
    }
}
