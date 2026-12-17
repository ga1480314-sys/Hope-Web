package org.apache.tools.ant.taskdefs;

import java.util.Hashtable;
import java.util.Map;
import java.util.function.Predicate;
import org.apache.tools.ant.BuildEvent;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.SubBuildListener;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.LogLevel;

/* JADX INFO: loaded from: classes2.dex */
public class Recorder extends Task implements SubBuildListener {
    private static Map<String, RecorderEntry> recorderEntries = new Hashtable();
    private String filename = null;
    private Boolean append = null;
    private Boolean start = null;
    private int loglevel = -1;
    private boolean emacsMode = false;

    public static class VerbosityLevelChoices extends LogLevel {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void buildStarted(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void messageLogged(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.SubBuildListener
    public void subBuildStarted(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void targetFinished(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void targetStarted(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void taskFinished(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void taskStarted(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.Task
    public void init() {
        getProject().addBuildListener(this);
    }

    public void setName(String str) {
        this.filename = str;
    }

    public void setAction(ActionChoices actionChoices) {
        if (actionChoices.getValue().equalsIgnoreCase("start")) {
            this.start = Boolean.TRUE;
        } else {
            this.start = Boolean.FALSE;
        }
    }

    public void setAppend(boolean z) {
        this.append = z ? Boolean.TRUE : Boolean.FALSE;
    }

    public void setEmacsMode(boolean z) {
        this.emacsMode = z;
    }

    public void setLoglevel(VerbosityLevelChoices verbosityLevelChoices) {
        this.loglevel = verbosityLevelChoices.getLevel();
    }

    public void setLogLevel(LogLevel logLevel) {
        this.loglevel = logLevel.getLevel();
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if (this.filename == null) {
            throw new BuildException("No filename specified");
        }
        getProject().log("setting a recorder for name " + this.filename, 4);
        RecorderEntry recorder = getRecorder(this.filename, getProject());
        recorder.setMessageOutputLevel(this.loglevel);
        recorder.setEmacsMode(this.emacsMode);
        Boolean bool = this.start;
        if (bool != null) {
            if (bool.booleanValue()) {
                recorder.reopenFile();
                recorder.setRecordState(this.start);
            } else {
                recorder.setRecordState(this.start);
                recorder.closeFile();
            }
        }
    }

    public static class ActionChoices extends EnumeratedAttribute {
        private static final String[] VALUES = {"start", "stop"};

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return VALUES;
        }
    }

    protected RecorderEntry getRecorder(String str, Project project) throws BuildException {
        RecorderEntry recorderEntry = recorderEntries.get(str);
        if (recorderEntry == null) {
            recorderEntry = new RecorderEntry(str);
            Boolean bool = this.append;
            if (bool == null) {
                recorderEntry.openFile(false);
            } else {
                recorderEntry.openFile(bool.booleanValue());
            }
            recorderEntry.setProject(project);
            recorderEntries.put(str, recorderEntry);
        }
        return recorderEntry;
    }

    @Override // org.apache.tools.ant.BuildListener
    public void buildFinished(BuildEvent buildEvent) {
        cleanup();
    }

    @Override // org.apache.tools.ant.SubBuildListener
    public void subBuildFinished(BuildEvent buildEvent) {
        if (buildEvent.getProject() == getProject()) {
            cleanup();
        }
    }

    private void cleanup() {
        recorderEntries.entrySet().removeIf(new Predicate() { // from class: org.apache.tools.ant.taskdefs.Recorder$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return this.f$0.m2081lambda$cleanup$0$orgapachetoolsanttaskdefsRecorder((Map.Entry) obj);
            }
        });
        getProject().removeBuildListener(this);
    }

    /* JADX INFO: renamed from: lambda$cleanup$0$org-apache-tools-ant-taskdefs-Recorder, reason: not valid java name */
    /* synthetic */ boolean m2081lambda$cleanup$0$orgapachetoolsanttaskdefsRecorder(Map.Entry entry) {
        return ((RecorderEntry) entry.getValue()).getProject() == getProject();
    }
}
