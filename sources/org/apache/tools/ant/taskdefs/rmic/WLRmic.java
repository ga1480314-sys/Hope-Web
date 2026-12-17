package org.apache.tools.ant.taskdefs.rmic;

import org.apache.tools.ant.AntClassLoader;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.Commandline;

/* JADX INFO: loaded from: classes2.dex */
public class WLRmic extends DefaultRmicAdapter {
    public static final String COMPILER_NAME = "weblogic";
    public static final String ERROR_NO_WLRMIC_ON_CLASSPATH = "Cannot use WebLogic rmic, as it is not available. Add it to Ant's classpath with the -lib option";
    public static final String ERROR_WLRMIC_FAILED = "Error starting WebLogic rmic: ";
    public static final String UNSUPPORTED_STUB_OPTION = "Unsupported stub option: ";
    public static final String WLRMIC_CLASSNAME = "weblogic.rmic";
    public static final String WL_RMI_SKEL_SUFFIX = "_WLSkel";
    public static final String WL_RMI_STUB_SUFFIX = "_WLStub";

    @Override // org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter
    protected boolean areIiopAndIdlSupported() {
        return true;
    }

    @Override // org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter
    public String getSkelClassSuffix() {
        return WL_RMI_SKEL_SUFFIX;
    }

    @Override // org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter
    public String getStubClassSuffix() {
        return WL_RMI_STUB_SUFFIX;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0079 A[Catch: all -> 0x0072, TryCatch #2 {all -> 0x0072, blocks: (B:3:0x0015, B:6:0x0023, B:27:0x0075, B:29:0x0079, B:30:0x007b, B:31:0x007c, B:32:0x008b, B:7:0x0029, B:33:0x008c, B:34:0x009b), top: B:39:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:31:0x007c A[Catch: all -> 0x0072, TryCatch #2 {all -> 0x0072, blocks: (B:3:0x0015, B:6:0x0023, B:27:0x0075, B:29:0x0079, B:30:0x007b, B:31:0x007c, B:32:0x008b, B:7:0x0029, B:33:0x008c, B:34:0x009b), top: B:39:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:36:0x009e  */
    @Override // org.apache.tools.ant.taskdefs.rmic.RmicAdapter
    public boolean execute() throws Throwable {
        AntClassLoader antClassLoader;
        Class<?> cls;
        getRmic().log("Using WebLogic rmic", 3);
        Commandline commandline = setupRmicCommand(new String[]{"-noexit"});
        AntClassLoader antClassLoader2 = null;
        try {
            try {
                if (getRmic().getClasspath() == null) {
                    cls = Class.forName(WLRMIC_CLASSNAME);
                    antClassLoader = null;
                } else {
                    AntClassLoader antClassLoaderCreateClassLoader = getRmic().getProject().createClassLoader(getRmic().getClasspath());
                    try {
                        antClassLoader = antClassLoaderCreateClassLoader;
                        cls = Class.forName(WLRMIC_CLASSNAME, true, antClassLoaderCreateClassLoader);
                    } catch (ClassNotFoundException unused) {
                        throw new BuildException(ERROR_NO_WLRMIC_ON_CLASSPATH, getRmic().getLocation());
                    } catch (Exception e) {
                        e = e;
                        if (e instanceof BuildException) {
                            throw ((BuildException) e);
                        }
                        throw new BuildException(ERROR_WLRMIC_FAILED, e, getRmic().getLocation());
                    } catch (Throwable th) {
                        th = th;
                        antClassLoader2 = antClassLoaderCreateClassLoader;
                        if (antClassLoader2 != null) {
                            antClassLoader2.cleanup();
                        }
                        throw th;
                    }
                }
                try {
                    cls.getMethod("main", String[].class).invoke(null, commandline.getArguments());
                    if (antClassLoader != null) {
                        antClassLoader.cleanup();
                    }
                    return true;
                } catch (ClassNotFoundException unused2) {
                    throw new BuildException(ERROR_NO_WLRMIC_ON_CLASSPATH, getRmic().getLocation());
                } catch (Exception e2) {
                    e = e2;
                    if (e instanceof BuildException) {
                        throw ((BuildException) e);
                    }
                    throw new BuildException(ERROR_WLRMIC_FAILED, e, getRmic().getLocation());
                } catch (Throwable th2) {
                    th = th2;
                    antClassLoader2 = antClassLoader;
                    if (antClassLoader2 != null) {
                        antClassLoader2.cleanup();
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (ClassNotFoundException unused3) {
        } catch (Exception e3) {
            e = e3;
        }
    }

    @Override // org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter
    protected String[] preprocessCompilerArgs(String[] strArr) {
        return filterJvmCompilerArgs(strArr);
    }

    @Override // org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter
    protected String addStubVersionOptions() {
        String stubVersion = getRmic().getStubVersion();
        if (stubVersion == null) {
            return null;
        }
        getRmic().log(UNSUPPORTED_STUB_OPTION + stubVersion, 1);
        return null;
    }
}
