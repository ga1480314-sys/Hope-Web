package org.apache.tools.ant;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintStream;
import java.io.StringReader;
import java.text.DateFormat;
import java.util.Date;
import java.util.function.Supplier;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.tools.ant.util.DateUtils;
import org.apache.tools.ant.util.StringUtils;

/* JADX INFO: loaded from: classes2.dex */
public class DefaultLogger implements BuildLogger {
    public static final int LEFT_COLUMN_SIZE = 12;

    @Deprecated
    protected static final String lSep = StringUtils.LINE_SEP;
    protected PrintStream err;
    protected PrintStream out;
    protected int msgOutputLevel = 0;
    private long startTime = System.currentTimeMillis();
    protected boolean emacsMode = false;

    protected String getBuildFailedMessage() {
        return "BUILD FAILED";
    }

    protected String getBuildSuccessfulMessage() {
        return "BUILD SUCCESSFUL";
    }

    protected void log(String str) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void targetFinished(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void taskFinished(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void taskStarted(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildLogger
    public void setMessageOutputLevel(int i) {
        this.msgOutputLevel = i;
    }

    @Override // org.apache.tools.ant.BuildLogger
    public int getMessageOutputLevel() {
        return this.msgOutputLevel;
    }

    @Override // org.apache.tools.ant.BuildLogger
    public void setOutputPrintStream(PrintStream printStream) {
        this.out = new PrintStream((OutputStream) printStream, true);
    }

    @Override // org.apache.tools.ant.BuildLogger
    public void setErrorPrintStream(PrintStream printStream) {
        this.err = new PrintStream((OutputStream) printStream, true);
    }

    @Override // org.apache.tools.ant.BuildLogger
    public void setEmacsMode(boolean z) {
        this.emacsMode = z;
    }

    @Override // org.apache.tools.ant.BuildListener
    public void buildStarted(BuildEvent buildEvent) {
        this.startTime = System.currentTimeMillis();
    }

    static void throwableMessage(StringBuffer stringBuffer, Throwable th, boolean z) {
        boolean z2;
        Throwable cause;
        while (true) {
            z2 = th instanceof BuildException;
            if (z2 && (cause = th.getCause()) != null) {
                String string = th.toString();
                String string2 = cause.toString();
                if (!string.endsWith(string2)) {
                    break;
                }
                stringBuffer.append((CharSequence) string, 0, string.length() - string2.length());
                th = cause;
            } else {
                break;
            }
        }
        if (z || !z2) {
            stringBuffer.append(StringUtils.getStackTrace(th));
        } else {
            stringBuffer.append(String.format("%s%n", th));
        }
    }

    @Override // org.apache.tools.ant.BuildListener
    public void buildFinished(BuildEvent buildEvent) {
        Throwable exception = buildEvent.getException();
        StringBuffer stringBuffer = new StringBuffer();
        if (exception == null) {
            stringBuffer.append(String.format("%n%s", getBuildSuccessfulMessage()));
        } else {
            stringBuffer.append(String.format("%n%s%n", getBuildFailedMessage()));
            throwableMessage(stringBuffer, exception, 3 <= this.msgOutputLevel);
        }
        stringBuffer.append(String.format("%nTotal time: %s", formatTime(System.currentTimeMillis() - this.startTime)));
        String string = stringBuffer.toString();
        if (exception == null) {
            printMessage(string, this.out, 3);
        } else {
            printMessage(string, this.err, 0);
        }
        log(string);
    }

    @Override // org.apache.tools.ant.BuildListener
    public void targetStarted(BuildEvent buildEvent) {
        if (2 > this.msgOutputLevel || buildEvent.getTarget().getName().isEmpty()) {
            return;
        }
        String str = String.format("%n%s:", buildEvent.getTarget().getName());
        printMessage(str, this.out, buildEvent.getPriority());
        log(str);
    }

    @Override // org.apache.tools.ant.BuildListener
    public void messageLogged(BuildEvent buildEvent) {
        int priority = buildEvent.getPriority();
        if (priority <= this.msgOutputLevel) {
            StringBuilder sb = new StringBuilder();
            if (buildEvent.getTask() == null || this.emacsMode) {
                sb.append(buildEvent.getMessage());
            } else {
                String str = "[" + buildEvent.getTask().getTaskName() + "] ";
                int length = 12 - str.length();
                String str2 = length > 0 ? ((String) Stream.generate(new Supplier() { // from class: org.apache.tools.ant.DefaultLogger$$ExternalSyntheticLambda0
                    @Override // java.util.function.Supplier
                    public final Object get() {
                        return org.apache.commons.lang3.StringUtils.SPACE;
                    }
                }).limit(length).collect(Collectors.joining())) + str : str;
                try {
                    BufferedReader bufferedReader = new BufferedReader(new StringReader(buildEvent.getMessage()));
                    try {
                        sb.append((String) bufferedReader.lines().collect(Collectors.joining(System.lineSeparator() + str2, str2, "")));
                        bufferedReader.close();
                    } catch (Throwable th) {
                        try {
                            bufferedReader.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (IOException unused) {
                    sb.append(str).append(buildEvent.getMessage());
                }
            }
            Throwable exception = buildEvent.getException();
            if (4 <= this.msgOutputLevel && exception != null) {
                sb.append(String.format("%n%s: ", exception.getClass().getSimpleName())).append(StringUtils.getStackTrace(exception));
            }
            String string = sb.toString();
            if (priority != 0) {
                printMessage(string, this.out, priority);
            } else {
                printMessage(string, this.err, priority);
            }
            log(string);
        }
    }

    protected static String formatTime(long j) {
        return DateUtils.formatElapsedTime(j);
    }

    protected void printMessage(String str, PrintStream printStream, int i) {
        printStream.println(str);
    }

    protected String getTimestamp() {
        return DateFormat.getDateTimeInstance(3, 3).format(new Date(System.currentTimeMillis()));
    }

    protected String extractProjectName(BuildEvent buildEvent) {
        Project project = buildEvent.getProject();
        if (project != null) {
            return project.getName();
        }
        return null;
    }
}
