package org.apache.tools.ant;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PrintStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Properties;
import java.util.Set;
import java.util.Vector;
import java.util.function.BiConsumer;
import java.util.function.BinaryOperator;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Collectors;
import kotlin.UByte$$ExternalSyntheticBackport0;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.input.DefaultInputHandler;
import org.apache.tools.ant.input.InputHandler;
import org.apache.tools.ant.launch.AntMain;
import org.apache.tools.ant.listener.SilentLogger;
import org.apache.tools.ant.property.GetProperty;
import org.apache.tools.ant.property.ResolvePropertyMap;
import org.apache.tools.ant.taskdefs.optional.sos.SOSCmd;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;
import org.apache.tools.ant.util.ClasspathUtils;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.ProxySetup;
import org.apache.tools.ant.util.StreamUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class Main implements AntMain {
    public static final String DEFAULT_BUILD_FILENAME = "build.xml";
    private static final Set<String> LAUNCH_COMMANDS = Collections.unmodifiableSet(new HashSet(Arrays.asList("-lib", "-cp", "-noclasspath", "--noclasspath", "-nouserlib", "-main")));
    private static final GetProperty NOPROPERTIES = new GetProperty() { // from class: org.apache.tools.ant.Main$$ExternalSyntheticLambda6
        @Override // org.apache.tools.ant.property.GetProperty
        public final Object getProperty(String str) {
            return Main.lambda$static$0(str);
        }
    };
    private static String antVersion = null;
    private static String shortAntVersion = null;
    private File buildFile;
    private int msgOutputLevel = 2;
    private PrintStream out = System.out;
    private PrintStream err = System.err;
    private final Vector<String> targets = new Vector<>();
    private final Properties definedProps = new Properties();
    private final Vector<String> listeners = new Vector<>(1);
    private final Vector<String> propertyFiles = new Vector<>(1);
    private boolean allowInput = true;
    private boolean keepGoingMode = false;
    private String loggerClassname = null;
    private String inputHandlerClassname = null;
    private boolean emacsMode = false;
    private boolean silent = false;
    private boolean readyToRun = false;
    private boolean projectHelp = false;
    private boolean isLogFileUsed = false;
    private Integer threadPriority = null;
    private boolean proxy = false;
    private final Map<Class<?>, List<String>> extraArguments = new HashMap();

    static /* synthetic */ Target lambda$removeDuplicateTargets$7(Target target) {
        return target;
    }

    static /* synthetic */ Target lambda$removeDuplicateTargets$8(Target target, Target target2) {
        return target2;
    }

    static /* synthetic */ Object lambda$static$0(String str) {
        return null;
    }

    private static void printMessage(Throwable th) {
        String message = th.getMessage();
        if (message != null) {
            System.err.println(message);
        }
    }

    public static void start(String[] strArr, Properties properties, ClassLoader classLoader) {
        new Main().startAnt(strArr, properties, classLoader);
    }

    @Override // org.apache.tools.ant.launch.AntMain
    public void startAnt(String[] strArr, final Properties properties, ClassLoader classLoader) {
        int i;
        try {
            processArgs(strArr);
            if (properties != null) {
                properties.stringPropertyNames().forEach(new Consumer() { // from class: org.apache.tools.ant.Main$$ExternalSyntheticLambda4
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        this.f$0.m2050lambda$startAnt$1$orgapachetoolsantMain(properties, (String) obj);
                    }
                });
            }
            try {
                try {
                    try {
                        try {
                            runBuild(classLoader);
                            i = 0;
                        } catch (Throwable th) {
                            handleLogfile();
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th2.printStackTrace();
                        printMessage(th2);
                        handleLogfile();
                        i = 1;
                    }
                } catch (BuildException e) {
                    if (this.err != System.err) {
                        printMessage(e);
                    }
                    handleLogfile();
                    i = 1;
                }
            } catch (ExitStatusException e2) {
                int status = e2.getStatus();
                if (status != 0) {
                    throw e2;
                }
                i = status;
            }
            handleLogfile();
            exit(i);
        } catch (Throwable th3) {
            handleLogfile();
            printMessage(th3);
            exit(1);
        }
    }

    /* JADX INFO: renamed from: lambda$startAnt$1$org-apache-tools-ant-Main, reason: not valid java name */
    /* synthetic */ void m2050lambda$startAnt$1$orgapachetoolsantMain(Properties properties, String str) {
        this.definedProps.put(str, properties.getProperty(str));
    }

    protected void exit(int i) {
        System.exit(i);
    }

    private void handleLogfile() {
        if (this.isLogFileUsed) {
            FileUtils.close((OutputStream) this.out);
            FileUtils.close((OutputStream) this.err);
        }
    }

    public static void main(String[] strArr) {
        start(strArr, null, null);
    }

    public Main() {
    }

    @Deprecated
    protected Main(String[] strArr) throws BuildException {
        processArgs(strArr);
    }

    private void processArgs(String[] strArr) {
        boolean z;
        boolean z2;
        ArgumentProcessorRegistry argumentProcessorRegistry = ArgumentProcessorRegistry.getInstance();
        String str = null;
        boolean z3 = false;
        PrintStream printStream = null;
        int iHandleArgBuildFile = 0;
        boolean z4 = false;
        boolean z5 = false;
        boolean z6 = false;
        boolean z7 = false;
        while (iHandleArgBuildFile < strArr.length) {
            String str2 = strArr[iHandleArgBuildFile];
            if (str2.equals("-help") || str2.equals("-h")) {
                z = z3;
                z5 = true;
            } else if (str2.equals("-version")) {
                z = z3;
                z4 = true;
            } else if (str2.equals("-diagnostics")) {
                z = z3;
                z6 = true;
            } else if (str2.equals("-quiet") || str2.equals("-q")) {
                z = z3;
                this.msgOutputLevel = 1;
            } else if (str2.equals(SOSCmd.FLAG_VERBOSE) || str2.equals("-v")) {
                z = z3;
                this.msgOutputLevel = 3;
            } else if (str2.equals("-debug") || str2.equals("-d")) {
                z = z3;
                this.msgOutputLevel = 4;
            } else if (str2.equals("-silent") || str2.equals("-S")) {
                z = z3;
                this.silent = true;
            } else {
                if (str2.equals("-noinput")) {
                    this.allowInput = z3;
                } else if (str2.equals("-logfile") || str2.equals("-l")) {
                    try {
                        iHandleArgBuildFile++;
                        z = false;
                        printStream = new PrintStream(Files.newOutputStream(new File(strArr[iHandleArgBuildFile]).toPath(), new OpenOption[0]));
                        this.isLogFileUsed = true;
                    } catch (IOException unused) {
                        throw new BuildException("Cannot write on the specified log file. Make sure the path exists and you have write permissions.");
                    } catch (ArrayIndexOutOfBoundsException unused2) {
                        throw new BuildException("You must specify a log file when using the -log argument");
                    }
                } else {
                    if (str2.equals("-buildfile") || str2.equals(SOSCmd.FLAG_FILE) || str2.equals("-f")) {
                        iHandleArgBuildFile = handleArgBuildFile(strArr, iHandleArgBuildFile);
                    } else if (str2.equals("-listener")) {
                        iHandleArgBuildFile = handleArgListener(strArr, iHandleArgBuildFile);
                    } else if (str2.startsWith(MSVSSConstants.FLAG_CODEDIFF)) {
                        iHandleArgBuildFile = handleArgDefine(strArr, iHandleArgBuildFile);
                    } else if (str2.equals("-logger")) {
                        iHandleArgBuildFile = handleArgLogger(strArr, iHandleArgBuildFile);
                    } else if (str2.equals("-inputhandler")) {
                        iHandleArgBuildFile = handleArgInputHandler(strArr, iHandleArgBuildFile);
                    } else if (str2.equals("-emacs") || str2.equals("-e")) {
                        this.emacsMode = true;
                    } else if (str2.equals("-projecthelp") || str2.equals("-p")) {
                        this.projectHelp = true;
                    } else if (str2.equals("-find") || str2.equals("-s")) {
                        if (iHandleArgBuildFile < strArr.length - 1) {
                            iHandleArgBuildFile++;
                            str = strArr[iHandleArgBuildFile];
                        }
                        z7 = true;
                    } else if (str2.startsWith("-propertyfile")) {
                        iHandleArgBuildFile = handleArgPropertyFile(strArr, iHandleArgBuildFile);
                    } else if (str2.equals("-k") || str2.equals("-keep-going")) {
                        this.keepGoingMode = true;
                    } else if (str2.equals("-nice")) {
                        iHandleArgBuildFile = handleArgNice(strArr, iHandleArgBuildFile);
                    } else {
                        if (LAUNCH_COMMANDS.contains(str2)) {
                            throw new BuildException("Ant's Main method is being handed an option " + str2 + " that is only for the launcher class.\nThis can be caused by a version mismatch between the ant script/.bat file and Ant itself.");
                        }
                        if (str2.equals("-autoproxy")) {
                            this.proxy = true;
                        } else if (str2.startsWith("-")) {
                            Iterator<ArgumentProcessor> it = argumentProcessorRegistry.getProcessors().iterator();
                            while (true) {
                                if (!it.hasNext()) {
                                    z2 = false;
                                    break;
                                }
                                ArgumentProcessor next = it.next();
                                int arguments = next.readArguments(strArr, iHandleArgBuildFile);
                                if (arguments != -1) {
                                    this.extraArguments.computeIfAbsent(next.getClass(), new Function() { // from class: org.apache.tools.ant.Main$$ExternalSyntheticLambda5
                                        @Override // java.util.function.Function
                                        public final Object apply(Object obj) {
                                            return Main.lambda$processArgs$2((Class) obj);
                                        }
                                    }).addAll(Arrays.asList(strArr).subList(arguments, strArr.length));
                                    z2 = true;
                                    break;
                                }
                            }
                            if (!z2) {
                                System.err.println("Unknown argument: " + str2);
                                printUsage();
                                throw new BuildException("");
                            }
                        } else {
                            this.targets.addElement(str2);
                        }
                    }
                    z = false;
                }
                z = z3;
            }
            iHandleArgBuildFile++;
            z3 = z;
        }
        int i = this.msgOutputLevel;
        if (i >= 3 || z4) {
            printVersion(i);
        }
        if (z5 || z4 || z6) {
            if (z5) {
                printUsage();
            }
            if (z6) {
                Diagnostics.doReport(System.out, this.msgOutputLevel);
                return;
            }
            return;
        }
        if (this.buildFile == null) {
            if (z7) {
                if (str != null) {
                    this.buildFile = findBuildFile(System.getProperty("user.dir"), str);
                } else {
                    Iterator<ProjectHelper> helpers = ProjectHelperRepository.getInstance().getHelpers();
                    do {
                        String defaultBuildFile = helpers.next().getDefaultBuildFile();
                        if (this.msgOutputLevel >= 3) {
                            System.out.println("Searching the default build file: " + defaultBuildFile);
                        }
                        File fileFindBuildFile = findBuildFile(System.getProperty("user.dir"), defaultBuildFile);
                        this.buildFile = fileFindBuildFile;
                        if (fileFindBuildFile != null) {
                            break;
                        }
                    } while (helpers.hasNext());
                }
                if (this.buildFile == null) {
                    throw new BuildException("Could not locate a build file!");
                }
            } else {
                Iterator<ProjectHelper> helpers2 = ProjectHelperRepository.getInstance().getHelpers();
                do {
                    this.buildFile = new File(helpers2.next().getDefaultBuildFile());
                    if (this.msgOutputLevel >= 3) {
                        System.out.println("Trying the default build file: " + this.buildFile);
                    }
                    if (this.buildFile.exists()) {
                        break;
                    }
                } while (helpers2.hasNext());
            }
        }
        if (!this.buildFile.exists()) {
            System.out.println("Buildfile: " + this.buildFile + " does not exist!");
            throw new BuildException("Build failed");
        }
        if (this.buildFile.isDirectory()) {
            File file = new File(this.buildFile, DEFAULT_BUILD_FILENAME);
            if (file.isFile()) {
                this.buildFile = file;
            } else {
                System.out.println("What? Buildfile: " + this.buildFile + " is a dir!");
                throw new BuildException("Build failed");
            }
        }
        this.buildFile = FileUtils.getFileUtils().normalize(this.buildFile.getAbsolutePath());
        loadPropertyFiles();
        if (this.msgOutputLevel >= 2) {
            System.out.println("Buildfile: " + this.buildFile);
        }
        if (printStream != null) {
            this.out = printStream;
            this.err = printStream;
            System.setOut(printStream);
            System.setErr(this.err);
        }
        this.readyToRun = true;
    }

    static /* synthetic */ List lambda$processArgs$2(Class cls) {
        return new ArrayList();
    }

    private int handleArgBuildFile(String[] strArr, int i) {
        try {
            int i2 = i + 1;
            this.buildFile = new File(strArr[i2].replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar));
            return i2;
        } catch (ArrayIndexOutOfBoundsException unused) {
            throw new BuildException("You must specify a buildfile when using the -buildfile argument");
        }
    }

    private int handleArgListener(String[] strArr, int i) {
        try {
            int i2 = i + 1;
            this.listeners.addElement(strArr[i2]);
            return i2;
        } catch (ArrayIndexOutOfBoundsException unused) {
            throw new BuildException("You must specify a classname when using the -listener argument");
        }
    }

    private int handleArgDefine(String[] strArr, int i) {
        String strSubstring;
        String strSubstring2 = strArr[i].substring(2);
        int iIndexOf = strSubstring2.indexOf(61);
        if (iIndexOf > 0) {
            strSubstring = strSubstring2.substring(iIndexOf + 1);
            strSubstring2 = strSubstring2.substring(0, iIndexOf);
        } else if (i < strArr.length - 1) {
            i++;
            strSubstring = strArr[i];
        } else {
            throw new BuildException("Missing value for property " + strSubstring2);
        }
        this.definedProps.put(strSubstring2, strSubstring);
        return i;
    }

    private int handleArgLogger(String[] strArr, int i) {
        if (this.loggerClassname != null) {
            throw new BuildException("Only one logger class may be specified.");
        }
        int i2 = i + 1;
        try {
            this.loggerClassname = strArr[i2];
            return i2;
        } catch (ArrayIndexOutOfBoundsException unused) {
            throw new BuildException("You must specify a classname when using the -logger argument");
        }
    }

    private int handleArgInputHandler(String[] strArr, int i) {
        if (this.inputHandlerClassname != null) {
            throw new BuildException("Only one input handler class may be specified.");
        }
        int i2 = i + 1;
        try {
            this.inputHandlerClassname = strArr[i2];
            return i2;
        } catch (ArrayIndexOutOfBoundsException unused) {
            throw new BuildException("You must specify a classname when using the -inputhandler argument");
        }
    }

    private int handleArgPropertyFile(String[] strArr, int i) {
        try {
            int i2 = i + 1;
            this.propertyFiles.addElement(strArr[i2]);
            return i2;
        } catch (ArrayIndexOutOfBoundsException unused) {
            throw new BuildException("You must specify a property filename when using the -propertyfile argument");
        }
    }

    private int handleArgNice(String[] strArr, int i) {
        int i2 = i + 1;
        try {
            Integer numDecode = Integer.decode(strArr[i2]);
            this.threadPriority = numDecode;
            if (numDecode.intValue() < 1 || this.threadPriority.intValue() > 10) {
                throw new BuildException("Niceness value is out of the range 1-10");
            }
            return i2;
        } catch (ArrayIndexOutOfBoundsException unused) {
            throw new BuildException("You must supply a niceness value (1-10) after the -nice option");
        } catch (NumberFormatException unused2) {
            throw new BuildException("Unrecognized niceness value: " + strArr[i2]);
        }
    }

    private void loadPropertyFiles() {
        for (String str : this.propertyFiles) {
            final Properties properties = new Properties();
            try {
                InputStream inputStreamNewInputStream = Files.newInputStream(Paths.get(str, new String[0]), new OpenOption[0]);
                try {
                    properties.load(inputStreamNewInputStream);
                    if (inputStreamNewInputStream != null) {
                        inputStreamNewInputStream.close();
                    }
                } catch (Throwable th) {
                    if (inputStreamNewInputStream != null) {
                        try {
                            inputStreamNewInputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (IOException e) {
                System.out.println("Could not load property file " + str + ": " + e.getMessage());
            }
            properties.stringPropertyNames().stream().filter(new Predicate() { // from class: org.apache.tools.ant.Main$$ExternalSyntheticLambda2
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return this.f$0.m2048lambda$loadPropertyFiles$3$orgapachetoolsantMain((String) obj);
                }
            }).forEach(new Consumer() { // from class: org.apache.tools.ant.Main$$ExternalSyntheticLambda3
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m2049lambda$loadPropertyFiles$4$orgapachetoolsantMain(properties, (String) obj);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$loadPropertyFiles$3$org-apache-tools-ant-Main, reason: not valid java name */
    /* synthetic */ boolean m2048lambda$loadPropertyFiles$3$orgapachetoolsantMain(String str) {
        return this.definedProps.getProperty(str) == null;
    }

    /* JADX INFO: renamed from: lambda$loadPropertyFiles$4$org-apache-tools-ant-Main, reason: not valid java name */
    /* synthetic */ void m2049lambda$loadPropertyFiles$4$orgapachetoolsantMain(Properties properties, String str) {
        this.definedProps.put(str, properties.getProperty(str));
    }

    @Deprecated
    private File getParentFile(File file) {
        File parentFile = file.getParentFile();
        if (parentFile != null && this.msgOutputLevel >= 3) {
            System.out.println("Searching in " + parentFile.getAbsolutePath());
        }
        return parentFile;
    }

    private File findBuildFile(String str, String str2) {
        if (this.msgOutputLevel >= 2) {
            System.out.println("Searching for " + str2 + " ...");
        }
        File file = new File(new File(str).getAbsolutePath());
        File file2 = new File(file, str2);
        while (!file2.exists()) {
            file = getParentFile(file);
            if (file == null) {
                return null;
            }
            file2 = new File(file, str2);
        }
        return file2;
    }

    private void runBuild(ClassLoader classLoader) throws BuildException {
        if (this.readyToRun) {
            ArgumentProcessorRegistry argumentProcessorRegistry = ArgumentProcessorRegistry.getInstance();
            for (ArgumentProcessor argumentProcessor : argumentProcessorRegistry.getProcessors()) {
                List<String> list = this.extraArguments.get(argumentProcessor.getClass());
                if (list != null && argumentProcessor.handleArg(list)) {
                    return;
                }
            }
            Project project = new Project();
            project.setCoreLoader(classLoader);
            Throwable th = null;
            try {
                try {
                    addBuildListeners(project);
                    addInputHandler(project);
                    PrintStream printStream = System.err;
                    PrintStream printStream2 = System.out;
                    InputStream inputStream = System.in;
                    try {
                        if (this.allowInput) {
                            project.setDefaultInputStream(System.in);
                        }
                        System.setIn(new DemuxInputStream(project));
                        System.setOut(new PrintStream(new DemuxOutputStream(project, false)));
                        boolean z = true;
                        System.setErr(new PrintStream(new DemuxOutputStream(project, true)));
                        if (!this.projectHelp) {
                            project.fireBuildStarted();
                        }
                        if (this.threadPriority != null) {
                            try {
                                project.log("Setting Ant's thread priority to " + this.threadPriority, 3);
                                Thread.currentThread().setPriority(this.threadPriority.intValue());
                            } catch (SecurityException unused) {
                                project.log("A security manager refused to set the -nice value");
                            }
                        }
                        setProperties(project);
                        project.setKeepGoingMode(this.keepGoingMode);
                        if (this.proxy) {
                            new ProxySetup(project).enableProxies();
                        }
                        for (ArgumentProcessor argumentProcessor2 : argumentProcessorRegistry.getProcessors()) {
                            List<String> list2 = this.extraArguments.get(argumentProcessor2.getClass());
                            if (list2 != null) {
                                argumentProcessor2.prepareConfigure(project, list2);
                            }
                        }
                        ProjectHelper.configureProject(project, this.buildFile);
                        for (ArgumentProcessor argumentProcessor3 : argumentProcessorRegistry.getProcessors()) {
                            List<String> list3 = this.extraArguments.get(argumentProcessor3.getClass());
                            if (list3 != null && argumentProcessor3.handleArg(project, list3)) {
                                System.setOut(printStream2);
                                System.setErr(printStream);
                                System.setIn(inputStream);
                                if (this.projectHelp) {
                                    return;
                                }
                                try {
                                    project.fireBuildFinished(null);
                                    return;
                                } catch (Throwable th2) {
                                    System.err.println("Caught an exception while logging the end of the build.  Exception was:");
                                    th2.printStackTrace();
                                    throw new BuildException(th2);
                                }
                            }
                        }
                        if (!this.projectHelp) {
                            if (this.targets.isEmpty() && project.getDefaultTarget() != null) {
                                this.targets.addElement(project.getDefaultTarget());
                            }
                            project.executeTargets(this.targets);
                            System.setOut(printStream2);
                            System.setErr(printStream);
                            System.setIn(inputStream);
                            if (this.projectHelp) {
                                return;
                            }
                            try {
                                project.fireBuildFinished(null);
                                return;
                            } catch (Throwable th3) {
                                System.err.println("Caught an exception while logging the end of the build.  Exception was:");
                                th3.printStackTrace();
                                throw new BuildException(th3);
                            }
                        }
                        printDescription(project);
                        int i = this.msgOutputLevel;
                        boolean z2 = i > 2;
                        if (i <= 3) {
                            z = false;
                        }
                        printTargets(project, z2, z);
                        System.setOut(printStream2);
                        System.setErr(printStream);
                        System.setIn(inputStream);
                        if (this.projectHelp) {
                            return;
                        }
                        try {
                            project.fireBuildFinished(null);
                        } catch (Throwable th4) {
                            System.err.println("Caught an exception while logging the end of the build.  Exception was:");
                            th4.printStackTrace();
                            throw new BuildException(th4);
                        }
                    } catch (Throwable th5) {
                        System.setOut(printStream2);
                        System.setErr(printStream);
                        System.setIn(inputStream);
                        throw th5;
                    }
                } catch (Throwable th6) {
                    if (!this.projectHelp) {
                        try {
                            project.fireBuildFinished(null);
                        } catch (Throwable th7) {
                            System.err.println("Caught an exception while logging the end of the build.  Exception was:");
                            th7.printStackTrace();
                            if (0 != 0) {
                                System.err.println("There has been an error prior to that:");
                                th.printStackTrace();
                            }
                            throw new BuildException(th7);
                        }
                    } else if (0 != 0) {
                        project.log(th.toString(), 0);
                    }
                    throw th6;
                }
            } catch (Error | RuntimeException e) {
                throw e;
            }
        }
    }

    private void setProperties(final Project project) {
        project.init();
        PropertyHelper propertyHelper = PropertyHelper.getPropertyHelper(project);
        HashMap map = new HashMap(this.definedProps);
        new ResolvePropertyMap(project, NOPROPERTIES, propertyHelper.getExpanders()).resolveAllProperties(map, null, false);
        map.forEach(new BiConsumer() { // from class: org.apache.tools.ant.Main$$ExternalSyntheticLambda1
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                project.setUserProperty((String) obj, String.valueOf(obj2));
            }
        });
        project.setUserProperty(MagicNames.ANT_FILE, this.buildFile.getAbsolutePath());
        project.setUserProperty(MagicNames.ANT_FILE_TYPE, "file");
        project.setUserProperty(MagicNames.PROJECT_INVOKED_TARGETS, UByte$$ExternalSyntheticBackport0.m(",", this.targets));
    }

    protected void addBuildListeners(Project project) {
        project.addBuildListener(createLogger());
        int size = this.listeners.size();
        for (int i = 0; i < size; i++) {
            BuildListener buildListener = (BuildListener) ClasspathUtils.newInstance(this.listeners.elementAt(i), Main.class.getClassLoader(), BuildListener.class);
            project.setProjectReference(buildListener);
            project.addBuildListener(buildListener);
        }
    }

    private void addInputHandler(Project project) throws BuildException {
        InputHandler defaultInputHandler;
        String str = this.inputHandlerClassname;
        if (str == null) {
            defaultInputHandler = new DefaultInputHandler();
        } else {
            defaultInputHandler = (InputHandler) ClasspathUtils.newInstance(str, Main.class.getClassLoader(), InputHandler.class);
            project.setProjectReference(defaultInputHandler);
        }
        project.setInputHandler(defaultInputHandler);
    }

    private BuildLogger createLogger() {
        BuildLogger defaultLogger;
        if (this.silent) {
            defaultLogger = new SilentLogger();
            this.msgOutputLevel = 1;
            this.emacsMode = true;
        } else {
            String str = this.loggerClassname;
            if (str != null) {
                try {
                    defaultLogger = (BuildLogger) ClasspathUtils.newInstance(str, Main.class.getClassLoader(), BuildLogger.class);
                } catch (BuildException e) {
                    System.err.println("The specified logger class " + this.loggerClassname + " could not be used because " + e.getMessage());
                    throw e;
                }
            } else {
                defaultLogger = new DefaultLogger();
            }
        }
        defaultLogger.setMessageOutputLevel(this.msgOutputLevel);
        defaultLogger.setOutputPrintStream(this.out);
        defaultLogger.setErrorPrintStream(this.err);
        defaultLogger.setEmacsMode(this.emacsMode);
        return defaultLogger;
    }

    private static void printUsage() {
        System.out.println("ant [options] [target [target2 [target3] ...]]");
        System.out.println("Options: ");
        System.out.println("  -help, -h              print this message and exit");
        System.out.println("  -projecthelp, -p       print project help information and exit");
        System.out.println("  -version               print the version information and exit");
        System.out.println("  -diagnostics           print information that might be helpful to");
        System.out.println("                         diagnose or report problems and exit");
        System.out.println("  -quiet, -q             be extra quiet");
        System.out.println("  -silent, -S            print nothing but task outputs and build failures");
        System.out.println("  -verbose, -v           be extra verbose");
        System.out.println("  -debug, -d             print debugging information");
        System.out.println("  -emacs, -e             produce logging information without adornments");
        System.out.println("  -lib <path>            specifies a path to search for jars and classes");
        System.out.println("  -logfile <file>        use given file for log");
        System.out.println("    -l     <file>                ''");
        System.out.println("  -logger <classname>    the class which is to perform logging");
        System.out.println("  -listener <classname>  add an instance of class as a project listener");
        System.out.println("  -noinput               do not allow interactive input");
        System.out.println("  -buildfile <file>      use given buildfile");
        System.out.println("    -file    <file>              ''");
        System.out.println("    -f       <file>              ''");
        System.out.println("  -D<property>=<value>   use value for given property");
        System.out.println("  -keep-going, -k        execute all targets that do not depend");
        System.out.println("                         on failed target(s)");
        System.out.println("  -propertyfile <name>   load all properties from file with -D");
        System.out.println("                         properties taking precedence");
        System.out.println("  -inputhandler <class>  the class which will handle input requests");
        System.out.println("  -find <file>           (s)earch for buildfile towards the root of");
        System.out.println("    -s  <file>           the filesystem and use it");
        System.out.println("  -nice  number          A niceness value for the main thread:");
        System.out.println("                         1 (lowest) to 10 (highest); 5 is the default");
        System.out.println("  -nouserlib             Run ant without using the jar files from");
        System.out.println("                         ${user.home}/.ant/lib");
        System.out.println("  -noclasspath           Run ant without using CLASSPATH");
        System.out.println("  -autoproxy             Java1.5+: use the OS proxy settings");
        System.out.println("  -main <class>          override Ant's normal entry point");
        Iterator<ArgumentProcessor> it = ArgumentProcessorRegistry.getInstance().getProcessors().iterator();
        while (it.hasNext()) {
            it.next().printUsage(System.out);
        }
    }

    private static void printVersion(int i) throws BuildException {
        System.out.println(getAntVersion());
    }

    public static synchronized String getAntVersion() throws BuildException {
        if (antVersion == null) {
            try {
                Properties properties = new Properties();
                InputStream resourceAsStream = Main.class.getResourceAsStream("/org/apache/tools/ant/version.txt");
                properties.load(resourceAsStream);
                resourceAsStream.close();
                shortAntVersion = properties.getProperty("VERSION");
                antVersion = "Apache Ant(TM) version " + shortAntVersion + " compiled on " + properties.getProperty("DATE");
            } catch (IOException e) {
                throw new BuildException("Could not load the version information:" + e.getMessage());
            } catch (NullPointerException unused) {
                throw new BuildException("Could not load the version information.");
            }
        }
        return antVersion;
    }

    public static String getShortAntVersion() throws BuildException {
        if (shortAntVersion == null) {
            getAntVersion();
        }
        return shortAntVersion;
    }

    private static void printDescription(Project project) {
        if (project.getDescription() != null) {
            project.log(project.getDescription());
        }
    }

    private static Map<String, Target> removeDuplicateTargets(Map<String, Target> map) {
        final HashMap map2 = new HashMap();
        map.forEach(new BiConsumer() { // from class: org.apache.tools.ant.Main$$ExternalSyntheticLambda7
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                Main.lambda$removeDuplicateTargets$6(map2, (String) obj, (Target) obj2);
            }
        });
        return (Map) map2.values().stream().collect(Collectors.toMap(new Function() { // from class: org.apache.tools.ant.Main$$ExternalSyntheticLambda8
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Target) obj).getName();
            }
        }, new Function() { // from class: org.apache.tools.ant.Main$$ExternalSyntheticLambda9
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Main.lambda$removeDuplicateTargets$7((Target) obj);
            }
        }, new BinaryOperator() { // from class: org.apache.tools.ant.Main$$ExternalSyntheticLambda10
            @Override // java.util.function.BiFunction
            public final Object apply(Object obj, Object obj2) {
                return Main.lambda$removeDuplicateTargets$8((Target) obj, (Target) obj2);
            }
        }));
    }

    static /* synthetic */ void lambda$removeDuplicateTargets$6(Map map, String str, Target target) {
        Target target2 = (Target) map.get(target.getLocation());
        if (target2 == null || target2.getName().length() > str.length()) {
            map.put(target.getLocation(), target);
        }
    }

    private static void printTargets(Project project, boolean z, boolean z2) {
        Map<String, Target> mapRemoveDuplicateTargets = removeDuplicateTargets(project.getTargets());
        Vector vector = new Vector();
        Vector vector2 = new Vector();
        Vector vector3 = new Vector();
        Vector vector4 = new Vector();
        Vector vector5 = new Vector();
        int length = 0;
        for (Target target : mapRemoveDuplicateTargets.values()) {
            String name = target.getName();
            if (!name.isEmpty()) {
                String description = target.getDescription();
                if (description == null) {
                    int iFindTargetPosition = findTargetPosition(vector4, name);
                    vector4.insertElementAt(name, iFindTargetPosition);
                    if (z2) {
                        vector5.insertElementAt(target.getDependencies(), iFindTargetPosition);
                    }
                } else {
                    int iFindTargetPosition2 = findTargetPosition(vector, name);
                    vector.insertElementAt(name, iFindTargetPosition2);
                    vector2.insertElementAt(description, iFindTargetPosition2);
                    if (name.length() > length) {
                        length = name.length();
                    }
                    if (z2) {
                        vector3.insertElementAt(target.getDependencies(), iFindTargetPosition2);
                    }
                }
            }
        }
        printTargets(project, vector, vector2, vector3, "Main targets:", length);
        if (vector.isEmpty() ? true : z) {
            printTargets(project, vector4, null, vector5, "Other targets:", 0);
        }
        String defaultTarget = project.getDefaultTarget();
        if (defaultTarget == null || defaultTarget.isEmpty()) {
            return;
        }
        project.log("Default target: " + defaultTarget);
    }

    private static int findTargetPosition(Vector<String> vector, String str) {
        int size = vector.size();
        int i = size;
        for (int i2 = 0; i2 < size && i == size; i2++) {
            if (str.compareTo(vector.elementAt(i2)) < 0) {
                i = i2;
            }
        }
        return i;
    }

    private static void printTargets(Project project, Vector<String> vector, Vector<String> vector2, Vector<Enumeration<String>> vector3, String str, int i) {
        String strLineSeparator = System.lineSeparator();
        StringBuilder sb = new StringBuilder("    ");
        while (sb.length() <= i) {
            sb.append((CharSequence) sb);
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(str).append(strLineSeparator).append(strLineSeparator);
        int size = vector.size();
        for (int i2 = 0; i2 < size; i2++) {
            sb2.append(StringUtils.SPACE);
            sb2.append(vector.elementAt(i2));
            if (vector2 != null) {
                sb2.append(sb.substring(0, (i - vector.elementAt(i2).length()) + 2));
                sb2.append(vector2.elementAt(i2));
            }
            sb2.append(strLineSeparator);
            if (!vector3.isEmpty() && vector3.elementAt(i2).hasMoreElements()) {
                sb2.append((String) StreamUtils.enumerationAsStream(vector3.elementAt(i2)).collect(Collectors.joining(", ", "   depends on: ", strLineSeparator)));
            }
        }
        project.log(sb2.toString(), 1);
    }
}
