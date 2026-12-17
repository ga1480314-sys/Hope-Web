package org.apache.tools.ant.taskdefs;

import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.io.StringReader;
import java.io.UnsupportedEncodingException;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Vector;
import java.util.function.BiConsumer;
import java.util.function.Function;
import java.util.function.IntFunction;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.condition.Os;
import org.apache.tools.ant.taskdefs.launcher.CommandLauncher;
import org.apache.tools.ant.types.Commandline;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class Execute {
    public static final int INVALID = Integer.MAX_VALUE;
    private static final int ONE_SECOND = 1000;
    private static boolean environmentCaseInSensitive;
    private String[] cmdl;
    private String[] env;
    private int exitValue;
    private boolean newEnvironment;
    private Project project;
    private ExecuteStreamHandler streamHandler;
    private boolean useVMLauncher;
    private final ExecuteWatchdog watchdog;
    private File workingDirectory;
    private static String antWorkingDirectory = System.getProperty("user.dir");
    private static Map<String, String> procEnvironment = null;
    private static ProcessDestroyer processDestroyer = new ProcessDestroyer();

    @Deprecated
    public void setSpawn(boolean z) {
    }

    static {
        environmentCaseInSensitive = false;
        if (Os.isFamily(Os.FAMILY_WINDOWS)) {
            environmentCaseInSensitive = true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0057 A[Catch: IOException -> 0x00d2, all -> 0x00da, TRY_LEAVE, TryCatch #1 {IOException -> 0x00d2, blocks: (B:16:0x0024, B:18:0x0057, B:22:0x0060, B:24:0x0069, B:27:0x0073, B:28:0x008a, B:30:0x0092, B:31:0x00ad, B:33:0x00bb), top: B:45:0x0024, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:21:0x005f  */
    /* JADX WARN: Code duplicated, block: B:24:0x0069 A[Catch: IOException -> 0x00d2, all -> 0x00da, TryCatch #1 {IOException -> 0x00d2, blocks: (B:16:0x0024, B:18:0x0057, B:22:0x0060, B:24:0x0069, B:27:0x0073, B:28:0x008a, B:30:0x0092, B:31:0x00ad, B:33:0x00bb), top: B:45:0x0024, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:27:0x0073 A[Catch: IOException -> 0x00d2, all -> 0x00da, TryCatch #1 {IOException -> 0x00d2, blocks: (B:16:0x0024, B:18:0x0057, B:22:0x0060, B:24:0x0069, B:27:0x0073, B:28:0x008a, B:30:0x0092, B:31:0x00ad, B:33:0x00bb), top: B:45:0x0024, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:33:0x00bb A[Catch: IOException -> 0x00d2, all -> 0x00da, TRY_LEAVE, TryCatch #1 {IOException -> 0x00d2, blocks: (B:16:0x0024, B:18:0x0057, B:22:0x0060, B:24:0x0069, B:27:0x0073, B:28:0x008a, B:30:0x0092, B:31:0x00ad, B:33:0x00bb), top: B:45:0x0024, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:47:0x00b9 A[EDGE_INSN: B:47:0x00b9->B:32:0x00b9 BREAK  A[LOOP:0: B:22:0x0060->B:52:0x0060], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x0090 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x0071 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x00ad A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:51:0x0092 A[SYNTHETIC] */
    public static synchronized Map<String, String> getEnvironmentVariables() {
        BufferedReader bufferedReader;
        StringBuilder sb;
        String line;
        Map<String, String> map = procEnvironment;
        if (map != null) {
            return map;
        }
        if (!Os.isFamily(Os.FAMILY_VMS)) {
            try {
                Map<String, String> map2 = System.getenv();
                procEnvironment = map2;
                return map2;
            } catch (Exception e) {
                e.printStackTrace();
                procEnvironment = new LinkedHashMap();
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    Execute execute = new Execute(new PumpStreamHandler(byteArrayOutputStream));
                    execute.setCommandline(getProcEnvCommand());
                    execute.setNewenvironment(true);
                    execute.execute();
                    bufferedReader = new BufferedReader(new StringReader(toString(byteArrayOutputStream)));
                    if (Os.isFamily(Os.FAMILY_VMS)) {
                        Map<String, String> vMSLogicals = getVMSLogicals(bufferedReader);
                        procEnvironment = vMSLogicals;
                        return vMSLogicals;
                    }
                    sb = null;
                    while (true) {
                        line = bufferedReader.readLine();
                        if (line != null) {
                            break;
                        }
                        if (line.contains("=")) {
                            if (sb != null) {
                                int iIndexOf = sb.toString().indexOf(61);
                                procEnvironment.put(sb.substring(0, iIndexOf), sb.substring(iIndexOf + 1));
                            }
                            sb = new StringBuilder(line);
                        } else if (sb == null) {
                            sb = new StringBuilder(System.lineSeparator() + line);
                        } else {
                            sb.append(System.lineSeparator()).append(line);
                        }
                    }
                    if (sb != null) {
                        int iIndexOf2 = sb.toString().indexOf(61);
                        procEnvironment.put(sb.substring(0, iIndexOf2), sb.substring(iIndexOf2 + 1));
                    }
                    return procEnvironment;
                } catch (IOException e2) {
                    e2.printStackTrace();
                }
            }
        } else {
            procEnvironment = new LinkedHashMap();
            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
            Execute execute2 = new Execute(new PumpStreamHandler(byteArrayOutputStream2));
            execute2.setCommandline(getProcEnvCommand());
            execute2.setNewenvironment(true);
            execute2.execute();
            bufferedReader = new BufferedReader(new StringReader(toString(byteArrayOutputStream2)));
            if (Os.isFamily(Os.FAMILY_VMS)) {
                Map<String, String> vMSLogicals2 = getVMSLogicals(bufferedReader);
                procEnvironment = vMSLogicals2;
                return vMSLogicals2;
            }
            sb = null;
            while (true) {
                line = bufferedReader.readLine();
                if (line != null) {
                    break;
                    break;
                }
                if (line.contains("=")) {
                    if (sb != null) {
                        int iIndexOf3 = sb.toString().indexOf(61);
                        procEnvironment.put(sb.substring(0, iIndexOf3), sb.substring(iIndexOf3 + 1));
                    }
                    sb = new StringBuilder(line);
                } else if (sb == null) {
                    sb = new StringBuilder(System.lineSeparator() + line);
                } else {
                    sb.append(System.lineSeparator()).append(line);
                }
            }
            if (sb != null) {
                int iIndexOf4 = sb.toString().indexOf(61);
                procEnvironment.put(sb.substring(0, iIndexOf4), sb.substring(iIndexOf4 + 1));
            }
            return procEnvironment;
        }
        throw th;
    }

    @Deprecated
    public static synchronized Vector<String> getProcEnvironment() {
        final Vector<String> vector;
        vector = new Vector<>();
        getEnvironmentVariables().forEach(new BiConsumer() { // from class: org.apache.tools.ant.taskdefs.Execute$$ExternalSyntheticLambda0
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                vector.add(((String) obj) + "=" + ((String) obj2));
            }
        });
        return vector;
    }

    private static String[] getProcEnvCommand() {
        if (Os.isFamily(Os.FAMILY_OS2)) {
            return new String[]{"cmd", "/c", "set"};
        }
        if (Os.isFamily(Os.FAMILY_WINDOWS)) {
            if (Os.isFamily(Os.FAMILY_9X)) {
                return new String[]{"command.com", "/c", "set"};
            }
            return new String[]{"cmd", "/c", "set"};
        }
        if (Os.isFamily(Os.FAMILY_ZOS) || Os.isFamily(Os.FAMILY_UNIX)) {
            String[] strArr = new String[1];
            if (new File("/bin/env").canRead()) {
                strArr[0] = "/bin/env";
            } else if (new File("/usr/bin/env").canRead()) {
                strArr[0] = "/usr/bin/env";
            } else {
                strArr[0] = "env";
            }
            return strArr;
        }
        if (Os.isFamily(Os.FAMILY_NETWARE) || Os.isFamily(Os.FAMILY_OS400)) {
            return new String[]{"env"};
        }
        if (Os.isFamily(Os.FAMILY_VMS)) {
            return new String[]{"show", "logical"};
        }
        return null;
    }

    public static String toString(ByteArrayOutputStream byteArrayOutputStream) {
        try {
            if (Os.isFamily(Os.FAMILY_ZOS)) {
                return byteArrayOutputStream.toString("Cp1047");
            }
            if (Os.isFamily(Os.FAMILY_OS400)) {
                return byteArrayOutputStream.toString("Cp500");
            }
            return byteArrayOutputStream.toString();
        } catch (UnsupportedEncodingException unused) {
        }
    }

    public Execute() {
        this(new PumpStreamHandler(), null);
    }

    public Execute(ExecuteStreamHandler executeStreamHandler) {
        this(executeStreamHandler, null);
    }

    public Execute(ExecuteStreamHandler executeStreamHandler, ExecuteWatchdog executeWatchdog) {
        this.cmdl = null;
        this.env = null;
        this.exitValue = Integer.MAX_VALUE;
        this.workingDirectory = null;
        this.project = null;
        this.newEnvironment = false;
        this.useVMLauncher = true;
        setStreamHandler(executeStreamHandler);
        this.watchdog = executeWatchdog;
        if (Os.isFamily(Os.FAMILY_VMS)) {
            this.useVMLauncher = false;
        }
    }

    public void setStreamHandler(ExecuteStreamHandler executeStreamHandler) {
        this.streamHandler = executeStreamHandler;
    }

    public String[] getCommandline() {
        return this.cmdl;
    }

    public void setCommandline(String[] strArr) {
        this.cmdl = strArr;
    }

    public void setNewenvironment(boolean z) {
        this.newEnvironment = z;
    }

    public String[] getEnvironment() {
        String[] strArr = this.env;
        return (strArr == null || this.newEnvironment) ? strArr : patchEnvironment();
    }

    public void setEnvironment(String[] strArr) {
        this.env = strArr;
    }

    public void setWorkingDirectory(File file) {
        this.workingDirectory = file;
    }

    public File getWorkingDirectory() {
        File file = this.workingDirectory;
        return file == null ? new File(antWorkingDirectory) : file;
    }

    public void setAntRun(Project project) throws BuildException {
        this.project = project;
    }

    public void setVMLauncher(boolean z) {
        this.useVMLauncher = z;
    }

    public static Process launch(Project project, String[] strArr, String[] strArr2, File file, boolean z) throws IOException {
        if (file != null && !file.exists()) {
            throw new BuildException("%s doesn't exist.", file);
        }
        CommandLauncher vMLauncher = CommandLauncher.getVMLauncher(project);
        if (!z || vMLauncher == null) {
            vMLauncher = CommandLauncher.getShellLauncher(project);
        }
        return vMLauncher.exec(project, strArr, strArr2, file);
    }

    public int execute() throws IOException {
        File file = this.workingDirectory;
        if (file != null && !file.exists()) {
            throw new BuildException("%s doesn't exist.", this.workingDirectory);
        }
        Process processLaunch = launch(this.project, getCommandline(), getEnvironment(), this.workingDirectory, this.useVMLauncher);
        try {
            this.streamHandler.setProcessInputStream(processLaunch.getOutputStream());
            this.streamHandler.setProcessOutputStream(processLaunch.getInputStream());
            this.streamHandler.setProcessErrorStream(processLaunch.getErrorStream());
            this.streamHandler.start();
            try {
                try {
                    processDestroyer.add(processLaunch);
                    ExecuteWatchdog executeWatchdog = this.watchdog;
                    if (executeWatchdog != null) {
                        executeWatchdog.start(processLaunch);
                    }
                    waitFor(processLaunch);
                    ExecuteWatchdog executeWatchdog2 = this.watchdog;
                    if (executeWatchdog2 != null) {
                        executeWatchdog2.stop();
                    }
                    this.streamHandler.stop();
                    closeStreams(processLaunch);
                    ExecuteWatchdog executeWatchdog3 = this.watchdog;
                    if (executeWatchdog3 != null) {
                        executeWatchdog3.checkException();
                    }
                    int exitValue = getExitValue();
                    processDestroyer.remove(processLaunch);
                    return exitValue;
                } catch (ThreadDeath e) {
                    processLaunch.destroy();
                    throw e;
                }
            } catch (Throwable th) {
                processDestroyer.remove(processLaunch);
                throw th;
            }
        } catch (IOException e2) {
            processLaunch.destroy();
            throw e2;
        }
    }

    public void spawn() throws IOException {
        File file = this.workingDirectory;
        if (file != null && !file.exists()) {
            throw new BuildException("%s doesn't exist.", this.workingDirectory);
        }
        Process processLaunch = launch(this.project, getCommandline(), getEnvironment(), this.workingDirectory, this.useVMLauncher);
        if (Os.isFamily(Os.FAMILY_WINDOWS)) {
            try {
                Thread.sleep(1000L);
            } catch (InterruptedException unused) {
                this.project.log("interruption in the sleep after having spawned a process", 3);
            }
        }
        PumpStreamHandler pumpStreamHandler = new PumpStreamHandler(new OutputStream() { // from class: org.apache.tools.ant.taskdefs.Execute.1
            @Override // java.io.OutputStream
            public void write(int i) throws IOException {
            }
        });
        pumpStreamHandler.setProcessErrorStream(processLaunch.getErrorStream());
        pumpStreamHandler.setProcessOutputStream(processLaunch.getInputStream());
        pumpStreamHandler.start();
        processLaunch.getOutputStream().close();
        this.project.log("spawned process " + processLaunch.toString(), 3);
    }

    protected void waitFor(Process process) {
        try {
            process.waitFor();
            setExitValue(process.exitValue());
        } catch (InterruptedException unused) {
            process.destroy();
        }
    }

    protected void setExitValue(int i) {
        this.exitValue = i;
    }

    public int getExitValue() {
        return this.exitValue;
    }

    public static boolean isFailure(int i) {
        if (Os.isFamily(Os.FAMILY_VMS)) {
            if (i % 2 == 0) {
                return true;
            }
        } else if (i != 0) {
            return true;
        }
        return false;
    }

    public boolean isFailure() {
        return isFailure(getExitValue());
    }

    public boolean killedProcess() {
        ExecuteWatchdog executeWatchdog = this.watchdog;
        return executeWatchdog != null && executeWatchdog.killedProcess();
    }

    private String[] patchEnvironment() {
        if (Os.isFamily(Os.FAMILY_VMS)) {
            return this.env;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(getEnvironmentVariables());
        for (String str : this.env) {
            String strSubstring = str.substring(0, str.indexOf(61));
            if (linkedHashMap.remove(strSubstring) == null && environmentCaseInSensitive) {
                for (String str2 : linkedHashMap.keySet()) {
                    if (str2.equalsIgnoreCase(strSubstring)) {
                        strSubstring = str2;
                        break;
                    }
                }
            }
            linkedHashMap.put(strSubstring, str.substring(strSubstring.length() + 1));
        }
        return (String[]) linkedHashMap.entrySet().stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.Execute$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Execute.lambda$patchEnvironment$1((Map.Entry) obj);
            }
        }).toArray(new IntFunction() { // from class: org.apache.tools.ant.taskdefs.Execute$$ExternalSyntheticLambda2
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return Execute.lambda$patchEnvironment$2(i);
            }
        });
    }

    static /* synthetic */ String lambda$patchEnvironment$1(Map.Entry entry) {
        return ((String) entry.getKey()) + "=" + ((String) entry.getValue());
    }

    static /* synthetic */ String[] lambda$patchEnvironment$2(int i) {
        return new String[i];
    }

    public static void runCommand(Task task, String... strArr) throws BuildException {
        try {
            task.log(Commandline.describeCommand(strArr), 3);
            Execute execute = new Execute(new LogStreamHandler(task, 2, 0));
            execute.setAntRun(task.getProject());
            execute.setCommandline(strArr);
            int iExecute = execute.execute();
            if (isFailure(iExecute)) {
                throw new BuildException(strArr[0] + " failed with return code " + iExecute, task.getLocation());
            }
        } catch (IOException e) {
            throw new BuildException("Could not launch " + strArr[0] + ": " + e, task.getLocation());
        }
    }

    public static void closeStreams(Process process) {
        FileUtils.close(process.getInputStream());
        FileUtils.close(process.getOutputStream());
        FileUtils.close(process.getErrorStream());
    }

    private static Map<String, String> getVMSLogicals(BufferedReader bufferedReader) throws IOException {
        HashMap map = new HashMap();
        String str = null;
        String strSubstring = null;
        while (true) {
            String line = bufferedReader.readLine();
            if (line == null) {
                break;
            }
            if (line.startsWith("\t=")) {
                if (str != null) {
                    strSubstring = strSubstring + "," + line.substring(4, line.length() - 1);
                }
            } else if (line.startsWith("  \"")) {
                if (str != null) {
                    map.put(str, strSubstring);
                }
                int iIndexOf = line.indexOf(61);
                String strSubstring2 = line.substring(3, iIndexOf - 2);
                if (map.containsKey(strSubstring2)) {
                    str = null;
                } else {
                    strSubstring = line.substring(iIndexOf + 3, line.length() - 1);
                    str = strSubstring2;
                }
            }
        }
        if (str != null) {
            map.put(str, strSubstring);
        }
        return map;
    }
}
