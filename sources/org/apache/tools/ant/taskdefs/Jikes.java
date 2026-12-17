package org.apache.tools.ant.taskdefs;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.taskdefs.compilers.CompilerAdapterFactory;
import org.apache.tools.ant.taskdefs.condition.Os;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
@Deprecated
public class Jikes {
    private static final int MAX_FILES_ON_COMMAND_LINE = 250;
    protected String command;
    protected JikesOutputParser jop;
    protected Project project;

    protected Jikes(JikesOutputParser jikesOutputParser, String str, Project project) {
        System.err.println("As of Ant 1.2 released in October 2000, the Jikes class");
        System.err.println("is considered to be dead code by the Ant developers and is unmaintained.");
        System.err.println("Don't use it!");
        this.jop = jikesOutputParser;
        this.command = str;
        this.project = project;
    }

    protected void compile(String[] strArr) {
        String[] strArr2;
        File fileCreateTempFile = null;
        try {
            if (Os.isFamily(Os.FAMILY_WINDOWS) && strArr.length > 250) {
                fileCreateTempFile = FileUtils.getFileUtils().createTempFile(this.project, CompilerAdapterFactory.COMPILER_JIKES, "tmp", null, false, true);
                try {
                    BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(fileCreateTempFile));
                    try {
                        for (String str : strArr) {
                            bufferedWriter.write(str);
                            bufferedWriter.newLine();
                        }
                        bufferedWriter.flush();
                        strArr2 = new String[]{this.command, "@" + fileCreateTempFile.getAbsolutePath()};
                        bufferedWriter.close();
                    } catch (Throwable th) {
                        try {
                            bufferedWriter.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (IOException e) {
                    throw new BuildException("Error creating temporary file", e);
                }
            } else {
                String[] strArr3 = new String[strArr.length + 1];
                strArr3[0] = this.command;
                System.arraycopy(strArr, 0, strArr3, 1, strArr.length);
                strArr2 = strArr3;
            }
            try {
                Execute execute = new Execute(this.jop);
                execute.setAntRun(this.project);
                execute.setWorkingDirectory(this.project.getBaseDir());
                execute.setCommandline(strArr2);
                execute.execute();
                if (fileCreateTempFile == null || fileCreateTempFile.delete()) {
                    return;
                }
                fileCreateTempFile.deleteOnExit();
            } catch (IOException e2) {
                throw new BuildException("Error running Jikes compiler", e2);
            }
        } catch (Throwable th3) {
            if (fileCreateTempFile != null && !fileCreateTempFile.delete()) {
                fileCreateTempFile.deleteOnExit();
            }
            throw th3;
        }
    }
}
