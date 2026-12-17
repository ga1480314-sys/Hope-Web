package org.apache.tools.ant.taskdefs.rmic;

import java.io.IOException;
import java.io.OutputStream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.LogOutputStream;
import org.apache.tools.ant.types.Commandline;
import org.apache.tools.ant.util.JavaEnvUtils;

/* JADX INFO: loaded from: classes2.dex */
public class SunRmic extends DefaultRmicAdapter {
    public static final String COMPILER_NAME = "sun";
    public static final String ERROR_NO_RMIC_ON_CLASSPATH = "Cannot use SUN rmic, as it is not available.  A common solution is to set the environment variable JAVA_HOME";
    public static final String ERROR_NO_RMIC_ON_CLASSPATH_JAVA_9 = "Cannot use SUN rmic, as it is not available.  The class we try to use is part of the jdk.rmic module which may not be. Please use the 'forking' compiler for JDK 9+";
    public static final String ERROR_RMIC_FAILED = "Error starting SUN rmic: ";
    public static final String RMIC_CLASSNAME = "sun.rmi.rmic.Main";
    public static final String RMIC_EXECUTABLE = "rmic";

    @Override // org.apache.tools.ant.taskdefs.rmic.RmicAdapter
    public boolean execute() throws BuildException {
        getRmic().log("Using SUN rmic compiler", 3);
        Commandline commandline = setupRmicCommand();
        LogOutputStream logOutputStream = new LogOutputStream((Task) getRmic(), 1);
        try {
            try {
                try {
                    Class<?> cls = Class.forName(RMIC_CLASSNAME);
                    Object objNewInstance = cls.getConstructor(OutputStream.class, String.class).newInstance(logOutputStream, RMIC_EXECUTABLE);
                    boolean zEquals = Boolean.TRUE.equals(cls.getMethod("compile", String[].class).invoke(objNewInstance, commandline.getArguments()));
                    try {
                        logOutputStream.close();
                        return zEquals;
                    } catch (IOException e) {
                        throw new BuildException(e);
                    }
                } catch (Exception e2) {
                    if (e2 instanceof BuildException) {
                        throw ((BuildException) e2);
                    }
                    throw new BuildException(ERROR_RMIC_FAILED, e2, getRmic().getLocation());
                }
            } catch (ClassNotFoundException unused) {
                if (JavaEnvUtils.isAtLeastJavaVersion(JavaEnvUtils.JAVA_9)) {
                    throw new BuildException(ERROR_NO_RMIC_ON_CLASSPATH_JAVA_9, getRmic().getLocation());
                }
                throw new BuildException(ERROR_NO_RMIC_ON_CLASSPATH, getRmic().getLocation());
            }
        } catch (Throwable th) {
            try {
                logOutputStream.close();
            } catch (IOException unused2) {
            }
            throw th;
        }
    }

    @Override // org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter
    protected String[] preprocessCompilerArgs(String[] strArr) {
        return filterJvmCompilerArgs(strArr);
    }
}
