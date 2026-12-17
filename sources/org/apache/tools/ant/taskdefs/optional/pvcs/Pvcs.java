package org.apache.tools.ant.taskdefs.optional.pvcs;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.text.MessageFormat;
import java.text.ParseException;
import java.util.Iterator;
import java.util.Random;
import java.util.Vector;
import java.util.function.Function;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.Execute;
import org.apache.tools.ant.taskdefs.ExecuteStreamHandler;
import org.apache.tools.ant.taskdefs.LogOutputStream;
import org.apache.tools.ant.taskdefs.LogStreamHandler;
import org.apache.tools.ant.taskdefs.PumpStreamHandler;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;
import org.apache.tools.ant.types.Commandline;
import org.apache.tools.ant.util.FileUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class Pvcs extends Task {
    private static final String GET_EXE = "get";
    private static final String PCLI_EXE = "pcli";
    private static final int POS_1 = 1;
    private static final int POS_2 = 2;
    private static final int POS_3 = 3;
    private String config;
    private String revision;
    private String userId;
    private String pvcsProject = null;
    private Vector<PvcsProject> pvcsProjects = new Vector<>();
    private String workspace = null;
    private String repository = null;
    private String pvcsbin = null;
    private String force = null;
    private String promotiongroup = null;
    private String label = null;
    private boolean ignorerc = false;
    private boolean updateOnly = false;
    private String lineStart = "\"P:";
    private String filenameFormat = "{0}-arc({1})";

    protected int runCmd(Commandline commandline, ExecuteStreamHandler executeStreamHandler) {
        try {
            Project project = getProject();
            Execute execute = new Execute(executeStreamHandler);
            execute.setAntRun(project);
            execute.setWorkingDirectory(project.getBaseDir());
            execute.setCommandline(commandline.getCommandline());
            return execute.execute();
        } catch (IOException e) {
            throw new BuildException("Failed executing: " + commandline.toString() + ". Exception: " + e.getMessage(), getLocation());
        }
    }

    private String getExecutable(String str) {
        StringBuilder sb = new StringBuilder();
        if (getPvcsbin() != null) {
            if (this.pvcsbin.endsWith(File.separator)) {
                sb.append(this.pvcsbin);
            } else {
                sb.append(this.pvcsbin).append(File.separator);
            }
        }
        return sb.append(str).toString();
    }

    /* JADX WARN: Code duplicated, block: B:107:0x0349  */
    /* JADX WARN: Code duplicated, block: B:109:0x034e  */
    @Override // org.apache.tools.ant.Task
    public void execute() throws Throwable {
        File file;
        String str = this.repository;
        if (str == null || str.trim().isEmpty()) {
            throw new BuildException("Required argument repository not specified");
        }
        Commandline commandline = new Commandline();
        commandline.setExecutable(getExecutable(PCLI_EXE));
        commandline.createArgument().setValue("lvf");
        commandline.createArgument().setValue("-z");
        commandline.createArgument().setValue("-aw");
        if (getWorkspace() != null) {
            commandline.createArgument().setValue("-sp" + getWorkspace());
        }
        commandline.createArgument().setValue("-pr" + getRepository());
        String userId = getUserId();
        if (userId != null) {
            commandline.createArgument().setValue("-id" + userId);
        }
        if (getPvcsproject() == null && getPvcsprojects().isEmpty()) {
            this.pvcsProject = "/";
        }
        if (getPvcsproject() != null) {
            commandline.createArgument().setValue(getPvcsproject());
        }
        if (!getPvcsprojects().isEmpty()) {
            Iterator<PvcsProject> it = getPvcsprojects().iterator();
            while (it.hasNext()) {
                String name = it.next().getName();
                if (name == null || name.trim().isEmpty()) {
                    throw new BuildException("name is a required attribute of pvcsproject");
                }
                commandline.createArgument().setValue(name);
            }
        }
        File file2 = null;
        try {
            Random random = new Random(System.currentTimeMillis());
            File file3 = new File("pvcs_ant_" + random.nextLong() + ".log");
            try {
                OutputStream outputStreamNewOutputStream = Files.newOutputStream(file3.toPath(), new OpenOption[0]);
                file = new File("pvcs_ant_" + random.nextLong() + ".log");
                try {
                    log(commandline.describeCommand(), 3);
                    try {
                        int iRunCmd = runCmd(commandline, new PumpStreamHandler(outputStreamNewOutputStream, new LogOutputStream((Task) this, 1)));
                        FileUtils.close(outputStreamNewOutputStream);
                        if (Execute.isFailure(iRunCmd) && !this.ignorerc) {
                            throw new BuildException("Failed executing: " + commandline.toString(), getLocation());
                        }
                        if (!file3.exists()) {
                            throw new BuildException("Communication between ant and pvcs failed. No output generated from executing PVCS commandline interface \"pcli\" and \"get\"");
                        }
                        log("Creating folders", 2);
                        createFolders(file3);
                        massagePCLI(file3, file);
                        commandline.clearArgs();
                        commandline.setExecutable(getExecutable(GET_EXE));
                        if (getConfig() != null && !getConfig().isEmpty()) {
                            commandline.createArgument().setValue("-c" + getConfig());
                        }
                        if (getForce() != null && getForce().equals("yes")) {
                            commandline.createArgument().setValue("-Y");
                        } else {
                            commandline.createArgument().setValue(MSVSSConstants.VALUE_NO);
                        }
                        if (getPromotiongroup() != null) {
                            commandline.createArgument().setValue("-G" + getPromotiongroup());
                        } else if (getLabel() != null) {
                            commandline.createArgument().setValue("-v" + getLabel());
                        } else if (getRevision() != null) {
                            commandline.createArgument().setValue("-r" + getRevision());
                        }
                        if (this.updateOnly) {
                            commandline.createArgument().setValue(MSVSSConstants.FLAG_USER);
                        }
                        commandline.createArgument().setValue("@" + file.getAbsolutePath());
                        log("Getting files", 2);
                        log("Executing " + commandline.toString(), 3);
                        int iRunCmd2 = runCmd(commandline, new LogStreamHandler((Task) this, 2, 1));
                        if (iRunCmd2 != 0 && !this.ignorerc) {
                            throw new BuildException("Failed executing: " + commandline.toString() + ". Return code was " + iRunCmd2, getLocation());
                        }
                        file3.delete();
                        file.delete();
                    } catch (Throwable th) {
                        FileUtils.close(outputStreamNewOutputStream);
                        throw th;
                    }
                } catch (IOException e) {
                    e = e;
                    file2 = file3;
                    try {
                        throw new BuildException("Failed executing: " + commandline.toString() + ". Exception: " + e.getMessage(), getLocation());
                    } catch (Throwable th2) {
                        th = th2;
                        if (file2 != null) {
                            file2.delete();
                        }
                        if (file != null) {
                            file.delete();
                        }
                        throw th;
                    }
                } catch (ParseException e2) {
                    e = e2;
                    file2 = file3;
                    throw new BuildException("Failed executing: " + commandline.toString() + ". Exception: " + e.getMessage(), getLocation());
                } catch (Throwable th3) {
                    th = th3;
                    file2 = file3;
                    if (file2 != null) {
                        file2.delete();
                    }
                    if (file != null) {
                        file.delete();
                    }
                    throw th;
                }
            } catch (IOException e3) {
                e = e3;
                file = null;
                file2 = file3;
                throw new BuildException("Failed executing: " + commandline.toString() + ". Exception: " + e.getMessage(), getLocation());
            } catch (ParseException e4) {
                e = e4;
                file = null;
                file2 = file3;
                throw new BuildException("Failed executing: " + commandline.toString() + ". Exception: " + e.getMessage(), getLocation());
            } catch (Throwable th4) {
                th = th4;
                file = null;
            }
        } catch (IOException e5) {
            e = e5;
            file = null;
            throw new BuildException("Failed executing: " + commandline.toString() + ". Exception: " + e.getMessage(), getLocation());
        } catch (ParseException e6) {
            e = e6;
            file = null;
            throw new BuildException("Failed executing: " + commandline.toString() + ". Exception: " + e.getMessage(), getLocation());
        } catch (Throwable th5) {
            th = th5;
            file = null;
        }
    }

    private void createFolders(File file) throws IOException, ParseException {
        BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
        try {
            MessageFormat messageFormat = new MessageFormat(getFilenameFormat());
            for (String line = bufferedReader.readLine(); line != null; line = bufferedReader.readLine()) {
                log("Considering \"" + line + "\"", 3);
                if (line.startsWith("\"\\") || line.startsWith("\"/") || (line.length() > 3 && line.startsWith("\"") && Character.isLetter(line.charAt(1)) && String.valueOf(line.charAt(2)).equals(":") && String.valueOf(line.charAt(3)).equals("\\"))) {
                    String str = (String) messageFormat.parse(line)[1];
                    int iLastIndexOf = str.lastIndexOf(File.separator);
                    if (iLastIndexOf > -1) {
                        File file2 = new File(str.substring(0, iLastIndexOf));
                        if (file2.exists()) {
                            log(file2.getAbsolutePath() + " exists. Skipping", 3);
                        } else {
                            log("Creating " + file2.getAbsolutePath(), 3);
                            if (file2.mkdirs() || file2.isDirectory()) {
                                log("Created " + file2.getAbsolutePath(), 2);
                            } else {
                                log("Failed to create " + file2.getAbsolutePath(), 2);
                            }
                        }
                    } else {
                        log("File separator problem with " + line, 1);
                    }
                } else {
                    log("Skipped \"" + line + "\"", 3);
                }
            }
            bufferedReader.close();
        } catch (Throwable th) {
            try {
                bufferedReader.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private void massagePCLI(File file, File file2) throws IOException {
        final BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
        try {
            BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file2));
            try {
                Iterator it = new Iterable() { // from class: org.apache.tools.ant.taskdefs.optional.pvcs.Pvcs$$ExternalSyntheticLambda1
                    @Override // java.lang.Iterable
                    public final Iterator iterator() {
                        return bufferedReader.lines().map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.pvcs.Pvcs$$ExternalSyntheticLambda0
                            @Override // java.util.function.Function
                            public final Object apply(Object obj) {
                                return ((String) obj).replace('\\', FastIgnoreRule.PATH_SEPARATOR);
                            }
                        }).iterator();
                    }
                }.iterator();
                while (it.hasNext()) {
                    bufferedWriter.write((String) it.next());
                    bufferedWriter.newLine();
                }
                bufferedWriter.close();
                bufferedReader.close();
            } catch (Throwable th) {
                try {
                    bufferedWriter.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            try {
                bufferedReader.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }

    public String getRepository() {
        return this.repository;
    }

    public String getFilenameFormat() {
        return this.filenameFormat;
    }

    public void setFilenameFormat(String str) {
        this.filenameFormat = str;
    }

    public String getLineStart() {
        return this.lineStart;
    }

    public void setLineStart(String str) {
        this.lineStart = str;
    }

    public void setRepository(String str) {
        this.repository = str;
    }

    public String getPvcsproject() {
        return this.pvcsProject;
    }

    public void setPvcsproject(String str) {
        this.pvcsProject = str;
    }

    public Vector<PvcsProject> getPvcsprojects() {
        return this.pvcsProjects;
    }

    public String getWorkspace() {
        return this.workspace;
    }

    public void setWorkspace(String str) {
        this.workspace = str;
    }

    public String getPvcsbin() {
        return this.pvcsbin;
    }

    public void setPvcsbin(String str) {
        this.pvcsbin = str;
    }

    public String getForce() {
        return this.force;
    }

    public void setForce(String str) {
        this.force = "yes".equalsIgnoreCase(str) ? "yes" : "no";
    }

    public String getPromotiongroup() {
        return this.promotiongroup;
    }

    public void setPromotiongroup(String str) {
        this.promotiongroup = str;
    }

    public String getLabel() {
        return this.label;
    }

    public void setLabel(String str) {
        this.label = str;
    }

    public String getRevision() {
        return this.revision;
    }

    public void setRevision(String str) {
        this.revision = str;
    }

    public boolean getIgnoreReturnCode() {
        return this.ignorerc;
    }

    public void setIgnoreReturnCode(boolean z) {
        this.ignorerc = z;
    }

    public void addPvcsproject(PvcsProject pvcsProject) {
        this.pvcsProjects.addElement(pvcsProject);
    }

    public boolean getUpdateOnly() {
        return this.updateOnly;
    }

    public void setUpdateOnly(boolean z) {
        this.updateOnly = z;
    }

    public String getConfig() {
        return this.config;
    }

    public void setConfig(File file) {
        this.config = file.toString();
    }

    public String getUserId() {
        return this.userId;
    }

    public void setUserId(String str) {
        this.userId = str;
    }
}
