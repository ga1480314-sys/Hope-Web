package org.apache.tools.ant.taskdefs.optional.javah;

import java.io.IOException;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.Execute;
import org.apache.tools.ant.taskdefs.LogStreamHandler;
import org.apache.tools.ant.taskdefs.optional.Javah;
import org.apache.tools.ant.types.Commandline;
import org.apache.tools.ant.util.JavaEnvUtils;

/* JADX INFO: loaded from: classes2.dex */
public class ForkingJavah implements JavahAdapter {
    public static final String IMPLEMENTATION_NAME = "forking";

    @Override // org.apache.tools.ant.taskdefs.optional.javah.JavahAdapter
    public boolean compile(Javah javah) throws BuildException {
        Commandline commandline = SunJavah.setupJavahCommand(javah);
        Project project = javah.getProject();
        String jdkExecutable = JavaEnvUtils.getJdkExecutable("javah");
        javah.log("Running " + jdkExecutable, 3);
        commandline.setExecutable(jdkExecutable);
        String[] commandline2 = commandline.getCommandline();
        try {
            Execute execute = new Execute(new LogStreamHandler((Task) javah, 2, 1));
            execute.setAntRun(project);
            execute.setWorkingDirectory(project.getBaseDir());
            execute.setCommandline(commandline2);
            execute.execute();
            return !execute.isFailure();
        } catch (IOException e) {
            throw new BuildException("Error running " + jdkExecutable + " -maybe it is not on the path", e);
        }
    }
}
