package org.apache.tools.ant.taskdefs.optional;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Collections;
import java.util.Iterator;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.LongPredicate;
import java.util.function.ToLongFunction;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.ExecTask;
import org.apache.tools.ant.taskdefs.Execute;
import org.apache.tools.ant.taskdefs.LogOutputStream;
import org.apache.tools.ant.taskdefs.MatchingTask;
import org.apache.tools.ant.taskdefs.StreamPumper;
import org.apache.tools.ant.taskdefs.condition.Os;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class Cab extends MatchingTask {
    private static final int DEFAULT_RESULT = -99;
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private File baseDir;
    private File cabFile;
    private String cmdOptions;
    private boolean doCompress = true;
    private boolean doVerbose = false;
    private boolean filesetAdded = false;
    protected String archiveType = "cab";

    static /* synthetic */ boolean lambda$isUpToDate$1(long j, long j2) {
        return j2 < j;
    }

    public void setCabfile(File file) {
        this.cabFile = file;
    }

    public void setBasedir(File file) {
        this.baseDir = file;
    }

    public void setCompress(boolean z) {
        this.doCompress = z;
    }

    public void setVerbose(boolean z) {
        this.doVerbose = z;
    }

    public void setOptions(String str) {
        this.cmdOptions = str;
    }

    public void addFileset(FileSet fileSet) {
        if (this.filesetAdded) {
            throw new BuildException("Only one nested fileset allowed");
        }
        this.filesetAdded = true;
        this.fileset = fileSet;
    }

    protected void checkConfiguration() throws BuildException {
        File file = this.baseDir;
        if (file == null && !this.filesetAdded) {
            throw new BuildException("basedir attribute or one nested fileset is required!", getLocation());
        }
        if (file != null && !file.exists()) {
            throw new BuildException("basedir does not exist!", getLocation());
        }
        if (this.baseDir != null && this.filesetAdded) {
            throw new BuildException("Both basedir attribute and a nested fileset is not allowed");
        }
        if (this.cabFile == null) {
            throw new BuildException("cabfile attribute must be set!", getLocation());
        }
    }

    protected ExecTask createExec() throws BuildException {
        return new ExecTask(this);
    }

    protected boolean isUpToDate(Vector<String> vector) {
        final long jLastModified = this.cabFile.lastModified();
        return vector.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.Cab$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return this.f$0.m2094lambda$isUpToDate$0$orgapachetoolsanttaskdefsoptionalCab((String) obj);
            }
        }).mapToLong(new ToLongFunction() { // from class: org.apache.tools.ant.taskdefs.optional.Cab$$ExternalSyntheticLambda1
            @Override // java.util.function.ToLongFunction
            public final long applyAsLong(Object obj) {
                return ((File) obj).lastModified();
            }
        }).allMatch(new LongPredicate() { // from class: org.apache.tools.ant.taskdefs.optional.Cab$$ExternalSyntheticLambda2
            @Override // java.util.function.LongPredicate
            public final boolean test(long j) {
                return Cab.lambda$isUpToDate$1(jLastModified, j);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$isUpToDate$0$org-apache-tools-ant-taskdefs-optional-Cab, reason: not valid java name */
    /* synthetic */ File m2094lambda$isUpToDate$0$orgapachetoolsanttaskdefsoptionalCab(String str) {
        return FILE_UTILS.resolveFile(this.baseDir, str);
    }

    protected File createListFile(Vector<String> vector) throws IOException {
        File fileCreateTempFile = FILE_UTILS.createTempFile(getProject(), "ant", "", null, true, true);
        BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(fileCreateTempFile));
        try {
            Iterator<String> it = vector.iterator();
            while (it.hasNext()) {
                bufferedWriter.write(String.format("\"%s\"", it.next()));
                bufferedWriter.newLine();
            }
            bufferedWriter.close();
            return fileCreateTempFile;
        } catch (Throwable th) {
            try {
                bufferedWriter.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    protected void appendFiles(Vector<String> vector, DirectoryScanner directoryScanner) {
        Collections.addAll(vector, directoryScanner.getIncludedFiles());
    }

    protected Vector<String> getFileList() throws BuildException {
        Vector<String> vector = new Vector<>();
        File file = this.baseDir;
        if (file != null) {
            appendFiles(vector, super.getDirectoryScanner(file));
        } else {
            this.baseDir = this.fileset.getDir();
            appendFiles(vector, this.fileset.getDirectoryScanner(getProject()));
        }
        return vector;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        int iWaitFor;
        checkConfiguration();
        Vector<String> fileList = getFileList();
        if (isUpToDate(fileList)) {
            return;
        }
        log("Building " + this.archiveType + ": " + this.cabFile.getAbsolutePath());
        File fileCreateTempFile = null;
        if (!Os.isFamily(Os.FAMILY_WINDOWS)) {
            log("Using listcab/libcabinet", 3);
            final StringBuilder sb = new StringBuilder();
            fileList.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.Cab$$ExternalSyntheticLambda3
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    sb.append((String) obj).append("\n");
                }
            });
            sb.append("\n").append(this.cabFile.getAbsolutePath()).append("\n");
            try {
                Project project = getProject();
                String[] strArr = {"listcab"};
                File baseDir = this.baseDir;
                if (baseDir == null) {
                    baseDir = getProject().getBaseDir();
                }
                Process processLaunch = Execute.launch(project, strArr, null, baseDir, true);
                OutputStream outputStream = processLaunch.getOutputStream();
                LogOutputStream logOutputStream = new LogOutputStream((Task) this, 3);
                LogOutputStream logOutputStream2 = new LogOutputStream((Task) this, 0);
                StreamPumper streamPumper = new StreamPumper(processLaunch.getInputStream(), logOutputStream);
                StreamPumper streamPumper2 = new StreamPumper(processLaunch.getErrorStream(), logOutputStream2);
                new Thread(streamPumper).start();
                new Thread(streamPumper2).start();
                outputStream.write(sb.toString().getBytes());
                outputStream.flush();
                outputStream.close();
                try {
                    iWaitFor = processLaunch.waitFor();
                    try {
                        streamPumper.waitFor();
                        logOutputStream.close();
                        streamPumper2.waitFor();
                        logOutputStream2.close();
                    } catch (InterruptedException e) {
                        e = e;
                        log("Thread interrupted: " + e);
                    }
                } catch (InterruptedException e2) {
                    e = e2;
                    iWaitFor = DEFAULT_RESULT;
                }
                if (Execute.isFailure(iWaitFor)) {
                    log("Error executing listcab; error code: " + iWaitFor);
                    return;
                }
                return;
            } catch (IOException e3) {
                throw new BuildException("Problem creating " + this.cabFile + StringUtils.SPACE + e3.getMessage(), getLocation());
            }
        }
        try {
            File fileCreateListFile = createListFile(fileList);
            ExecTask execTaskCreateExec = createExec();
            execTaskCreateExec.setFailonerror(true);
            execTaskCreateExec.setDir(this.baseDir);
            if (!this.doVerbose) {
                fileCreateTempFile = FILE_UTILS.createTempFile(getProject(), "ant", "", null, true, true);
                execTaskCreateExec.setOutput(fileCreateTempFile);
            }
            execTaskCreateExec.setExecutable("cabarc");
            execTaskCreateExec.createArg().setValue("-r");
            execTaskCreateExec.createArg().setValue("-p");
            if (!this.doCompress) {
                execTaskCreateExec.createArg().setValue("-m");
                execTaskCreateExec.createArg().setValue("none");
            }
            if (this.cmdOptions != null) {
                execTaskCreateExec.createArg().setLine(this.cmdOptions);
            }
            execTaskCreateExec.createArg().setValue("n");
            execTaskCreateExec.createArg().setFile(this.cabFile);
            execTaskCreateExec.createArg().setValue("@" + fileCreateListFile.getAbsolutePath());
            execTaskCreateExec.execute();
            if (fileCreateTempFile != null) {
                fileCreateTempFile.delete();
            }
            fileCreateListFile.delete();
        } catch (IOException e4) {
            throw new BuildException("Problem creating " + this.cabFile + StringUtils.SPACE + e4.getMessage(), getLocation());
        }
    }
}
