package org.apache.tools.ant.taskdefs.compilers;

import androidx.exifinterface.media.ExifInterface;
import com.umeng.commonsdk.statistics.SdkVersion;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Objects;
import java.util.Optional;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Location;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.Execute;
import org.apache.tools.ant.taskdefs.Javac;
import org.apache.tools.ant.taskdefs.LogStreamHandler;
import org.apache.tools.ant.taskdefs.condition.Os;
import org.apache.tools.ant.taskdefs.optional.sos.SOSCmd;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;
import org.apache.tools.ant.types.Commandline;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.JavaEnvUtils;
import org.apache.tools.ant.util.StringUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public abstract class DefaultCompilerAdapter implements CompilerAdapter, CompilerAdapterExtension {
    private static final int COMMAND_LINE_LIMIT;
    private static final FileUtils FILE_UTILS;
    private static final Pattern JAVAC_ARG_FILE_CHARS_TO_QUOTE;

    @Deprecated
    protected static final String lSep;
    protected Javac attributes;
    protected Path bootclasspath;
    protected Path compileClasspath;
    protected File[] compileList;
    protected Path compileSourcepath;
    protected File destDir;
    protected String encoding;
    protected Path extdirs;
    protected boolean includeAntRuntime;
    protected boolean includeJavaRuntime;
    protected Location location;
    protected String memoryInitialSize;
    protected String memoryMaximumSize;
    protected Path moduleSourcepath;
    protected Path modulepath;
    protected Project project;
    protected String release;
    protected Path src;
    protected String target;
    protected Path upgrademodulepath;
    protected boolean debug = false;
    protected boolean optimize = false;
    protected boolean deprecation = false;
    protected boolean depend = false;
    protected boolean verbose = false;

    static {
        if (Os.isFamily(Os.FAMILY_OS2)) {
            COMMAND_LINE_LIMIT = 1000;
        } else {
            COMMAND_LINE_LIMIT = 4096;
        }
        FILE_UTILS = FileUtils.getFileUtils();
        lSep = StringUtils.LINE_SEP;
        JAVAC_ARG_FILE_CHARS_TO_QUOTE = Pattern.compile("[ #]");
    }

    @Override // org.apache.tools.ant.taskdefs.compilers.CompilerAdapter
    public void setJavac(Javac javac) {
        this.attributes = javac;
        this.src = javac.getSrcdir();
        this.destDir = javac.getDestdir();
        this.encoding = javac.getEncoding();
        this.debug = javac.getDebug();
        this.optimize = javac.getOptimize();
        this.deprecation = javac.getDeprecation();
        this.depend = javac.getDepend();
        this.verbose = javac.getVerbose();
        this.target = javac.getTarget();
        this.release = javac.getRelease();
        this.bootclasspath = javac.getBootclasspath();
        this.extdirs = javac.getExtdirs();
        this.compileList = javac.getFileList();
        this.compileClasspath = javac.getClasspath();
        this.modulepath = javac.getModulepath();
        this.upgrademodulepath = javac.getUpgrademodulepath();
        this.compileSourcepath = javac.getSourcepath();
        this.moduleSourcepath = javac.getModulesourcepath();
        this.project = javac.getProject();
        this.location = javac.getLocation();
        this.includeAntRuntime = javac.getIncludeantruntime();
        this.includeJavaRuntime = javac.getIncludejavaruntime();
        this.memoryInitialSize = javac.getMemoryInitialSize();
        this.memoryMaximumSize = javac.getMemoryMaximumSize();
        if (this.moduleSourcepath != null && this.src == null && this.compileSourcepath == null) {
            this.compileSourcepath = new Path(getProject());
        }
    }

    public Javac getJavac() {
        return this.attributes;
    }

    @Override // org.apache.tools.ant.taskdefs.compilers.CompilerAdapterExtension
    public String[] getSupportedFileExtensions() {
        return new String[]{"java"};
    }

    protected Project getProject() {
        return this.project;
    }

    protected Path getCompileClasspath() {
        Path path = new Path(this.project);
        if (this.destDir != null && getJavac().isIncludeDestClasses()) {
            path.setLocation(this.destDir);
        }
        Path path2 = this.compileClasspath;
        if (path2 == null) {
            path2 = new Path(this.project);
        }
        if (this.includeAntRuntime) {
            path.addExisting(path2.concatSystemClasspath("last"));
        } else {
            path.addExisting(path2.concatSystemClasspath("ignore"));
        }
        if (this.includeJavaRuntime) {
            path.addJavaRuntime();
        }
        return path;
    }

    protected Path getModulepath() {
        Path path = new Path(getProject());
        Path path2 = this.modulepath;
        if (path2 != null) {
            path.addExisting(path2);
        }
        return path;
    }

    protected Path getUpgrademodulepath() {
        Path path = new Path(getProject());
        Path path2 = this.upgrademodulepath;
        if (path2 != null) {
            path.addExisting(path2);
        }
        return path;
    }

    protected Path getModulesourcepath() {
        Path path = new Path(getProject());
        Path path2 = this.moduleSourcepath;
        if (path2 != null) {
            path.add(path2);
        }
        return path;
    }

    protected Commandline setupJavacCommandlineSwitches(Commandline commandline) {
        return setupJavacCommandlineSwitches(commandline, false);
    }

    protected Commandline setupJavacCommandlineSwitches(Commandline commandline, boolean z) {
        String debugLevel;
        Path compileClasspath = getCompileClasspath();
        Path path = this.compileSourcepath;
        if (path == null) {
            path = this.src;
        }
        String str = assumeJava1_2Plus() ? "-J-X" : "-J-";
        if (this.memoryInitialSize != null) {
            if (!this.attributes.isForkedJavac()) {
                this.attributes.log("Since fork is false, ignoring memoryInitialSize setting.", 1);
            } else {
                commandline.createArgument().setValue(str + "ms" + this.memoryInitialSize);
            }
        }
        if (this.memoryMaximumSize != null) {
            if (!this.attributes.isForkedJavac()) {
                this.attributes.log("Since fork is false, ignoring memoryMaximumSize setting.", 1);
            } else {
                commandline.createArgument().setValue(str + "mx" + this.memoryMaximumSize);
            }
        }
        if (this.attributes.getNowarn()) {
            commandline.createArgument().setValue("-nowarn");
        }
        if (this.deprecation) {
            commandline.createArgument().setValue("-deprecation");
        }
        if (this.destDir != null) {
            commandline.createArgument().setValue("-d");
            commandline.createArgument().setFile(this.destDir);
        }
        commandline.createArgument().setValue("-classpath");
        if (!assumeJava1_2Plus()) {
            final Path path2 = new Path(this.project);
            Optional optionalOfNullable = Optional.ofNullable(getBootClassPath());
            Objects.requireNonNull(path2);
            optionalOfNullable.ifPresent(new Consumer() { // from class: org.apache.tools.ant.taskdefs.compilers.DefaultCompilerAdapter$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    path2.append((Path) obj);
                }
            });
            Path path3 = this.extdirs;
            if (path3 != null) {
                path2.addExtdirs(path3);
            }
            path2.append(compileClasspath);
            path2.append(path);
            commandline.createArgument().setPath(path2);
        } else {
            commandline.createArgument().setPath(compileClasspath);
            if (path.size() > 0) {
                commandline.createArgument().setValue("-sourcepath");
                commandline.createArgument().setPath(path);
            }
            if (this.release == null || !assumeJava9Plus()) {
                if (this.target != null) {
                    commandline.createArgument().setValue("-target");
                    commandline.createArgument().setValue(this.target);
                }
                Path bootClassPath = getBootClassPath();
                if (!bootClassPath.isEmpty()) {
                    commandline.createArgument().setValue("-bootclasspath");
                    commandline.createArgument().setPath(bootClassPath);
                }
            }
            Path path4 = this.extdirs;
            if (path4 != null && !path4.isEmpty()) {
                commandline.createArgument().setValue("-extdirs");
                commandline.createArgument().setPath(this.extdirs);
            }
        }
        if (this.encoding != null) {
            commandline.createArgument().setValue("-encoding");
            commandline.createArgument().setValue(this.encoding);
        }
        if (this.debug) {
            if (z && assumeJava1_2Plus() && (debugLevel = this.attributes.getDebugLevel()) != null) {
                commandline.createArgument().setValue("-g:" + debugLevel);
            } else {
                commandline.createArgument().setValue("-g");
            }
        } else if (getNoDebugArgument() != null) {
            commandline.createArgument().setValue(getNoDebugArgument());
        }
        if (this.optimize) {
            commandline.createArgument().setValue(MSVSSConstants.FLAG_OUTPUT);
        }
        if (this.depend) {
            if (assumeJava1_3Plus()) {
                this.attributes.log("depend attribute is not supported by the modern compiler", 1);
            } else if (assumeJava1_2Plus()) {
                commandline.createArgument().setValue("-Xdepend");
            } else {
                commandline.createArgument().setValue("-depend");
            }
        }
        if (this.verbose) {
            commandline.createArgument().setValue(SOSCmd.FLAG_VERBOSE);
        }
        addCurrentCompilerArgs(commandline);
        return commandline;
    }

    protected Commandline setupModernJavacCommandlineSwitches(Commandline commandline) {
        setupJavacCommandlineSwitches(commandline, true);
        if (assumeJava1_4Plus()) {
            String target = this.attributes.getTarget();
            String source = this.attributes.getSource();
            if (this.release == null || !assumeJava9Plus()) {
                if (this.release != null) {
                    this.attributes.log("Support for javac --release has been added in Java9 ignoring it");
                }
                if (source != null) {
                    commandline.createArgument().setValue("-source");
                    commandline.createArgument().setValue(adjustSourceValue(source));
                } else if (target != null && mustSetSourceForTarget(target)) {
                    setImplicitSourceSwitch(commandline, target, adjustSourceValue(target));
                }
            } else {
                if (target != null || source != null || getBootClassPath().size() > 0) {
                    this.attributes.log("Ignoring source, target and bootclasspath as release has been set", 1);
                }
                commandline.createArgument().setValue("--release");
                commandline.createArgument().setValue(this.release);
            }
        }
        Path modulesourcepath = getModulesourcepath();
        if (!modulesourcepath.isEmpty()) {
            commandline.createArgument().setValue("--module-source-path");
            commandline.createArgument().setPath(modulesourcepath);
        }
        Path modulepath = getModulepath();
        if (!modulepath.isEmpty()) {
            commandline.createArgument().setValue("--module-path");
            commandline.createArgument().setPath(modulepath);
        }
        Path upgrademodulepath = getUpgrademodulepath();
        if (!upgrademodulepath.isEmpty()) {
            commandline.createArgument().setValue("--upgrade-module-path");
            commandline.createArgument().setPath(upgrademodulepath);
        }
        if (this.attributes.getNativeHeaderDir() != null) {
            if (!assumeJava1_8Plus()) {
                this.attributes.log("Support for javac -h has been added in Java8, ignoring it");
            } else {
                commandline.createArgument().setValue("-h");
                commandline.createArgument().setFile(this.attributes.getNativeHeaderDir());
            }
        }
        return commandline;
    }

    protected Commandline setupModernJavacCommand() {
        Commandline commandline = new Commandline();
        setupModernJavacCommandlineSwitches(commandline);
        logAndAddFilesToCompile(commandline);
        return commandline;
    }

    protected Commandline setupJavacCommand() {
        return setupJavacCommand(false);
    }

    protected Commandline setupJavacCommand(boolean z) {
        Commandline commandline = new Commandline();
        setupJavacCommandlineSwitches(commandline, z);
        logAndAddFilesToCompile(commandline);
        return commandline;
    }

    protected void logAndAddFilesToCompile(final Commandline commandline) {
        this.attributes.log("Compilation " + commandline.describeArguments(), 3);
        Javac javac = this.attributes;
        Object[] objArr = new Object[1];
        objArr[0] = this.compileList.length == 1 ? "File" : "Files";
        javac.log(String.format("%s to be compiled:", objArr), 3);
        this.attributes.log((String) Stream.of((Object[]) this.compileList).map(new Function() { // from class: org.apache.tools.ant.taskdefs.compilers.DefaultCompilerAdapter$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((File) obj).getAbsolutePath();
            }
        }).peek(new Consumer() { // from class: org.apache.tools.ant.taskdefs.compilers.DefaultCompilerAdapter$$ExternalSyntheticLambda2
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                commandline.createArgument().setValue((String) obj);
            }
        }).map(new Function() { // from class: org.apache.tools.ant.taskdefs.compilers.DefaultCompilerAdapter$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return String.format("    %s%n", (String) obj);
            }
        }).collect(Collectors.joining("")), 3);
    }

    protected int executeExternalCompile(String[] strArr, int i) {
        return executeExternalCompile(strArr, i, true);
    }

    protected int executeExternalCompile(String[] strArr, int i, boolean z) {
        String[] strArr2;
        File fileCreateTempFile = null;
        try {
            if (Commandline.toString(strArr).length() <= COMMAND_LINE_LIMIT || i < 0) {
                strArr2 = strArr;
            } else {
                try {
                    fileCreateTempFile = FILE_UTILS.createTempFile(getProject(), "files", "", getJavac().getTempdir(), true, true);
                    BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(fileCreateTempFile));
                    for (int i2 = i; i2 < strArr.length; i2++) {
                        try {
                            if (z && JAVAC_ARG_FILE_CHARS_TO_QUOTE.matcher(strArr[i2]).find()) {
                                strArr[i2] = strArr[i2].replace(File.separatorChar, FastIgnoreRule.PATH_SEPARATOR);
                                bufferedWriter.write("\"" + strArr[i2] + "\"");
                            } else {
                                bufferedWriter.write(strArr[i2]);
                            }
                            bufferedWriter.newLine();
                        } catch (Throwable th) {
                            try {
                                bufferedWriter.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                            throw th;
                        }
                    }
                    bufferedWriter.flush();
                    strArr2 = new String[i + 1];
                    System.arraycopy(strArr, 0, strArr2, 0, i);
                    strArr2[i] = "@" + fileCreateTempFile;
                    bufferedWriter.close();
                } catch (IOException e) {
                    throw new BuildException("Error creating temporary file", e, this.location);
                }
            }
            try {
                Execute execute = new Execute(new LogStreamHandler((Task) this.attributes, 2, 1));
                if (Os.isFamily(Os.FAMILY_VMS)) {
                    execute.setVMLauncher(true);
                }
                execute.setAntRun(this.project);
                execute.setWorkingDirectory(this.project.getBaseDir());
                execute.setCommandline(strArr2);
                execute.execute();
                int exitValue = execute.getExitValue();
                if (fileCreateTempFile != null) {
                    fileCreateTempFile.delete();
                }
                return exitValue;
            } catch (IOException e2) {
                throw new BuildException("Error running " + strArr[0] + " compiler", e2, this.location);
            }
        } catch (Throwable th3) {
            if (fileCreateTempFile != null) {
                fileCreateTempFile.delete();
            }
            throw th3;
        }
    }

    @Deprecated
    protected void addExtdirsToClasspath(Path path) {
        path.addExtdirs(this.extdirs);
    }

    protected void addCurrentCompilerArgs(Commandline commandline) {
        commandline.addArguments(getJavac().getCurrentCompilerArgs());
    }

    @Deprecated
    protected boolean assumeJava11() {
        return assumeJava1_1Plus() && !assumeJava1_2Plus();
    }

    protected boolean assumeJava1_1Plus() {
        return CompilerAdapterFactory.COMPILER_JAVAC_1_1.equalsIgnoreCase(this.attributes.getCompilerVersion()) || assumeJava1_2Plus();
    }

    @Deprecated
    protected boolean assumeJava12() {
        return assumeJava1_2Plus() && !assumeJava1_3Plus();
    }

    protected boolean assumeJava1_2Plus() {
        return CompilerAdapterFactory.COMPILER_JAVAC_1_2.equalsIgnoreCase(this.attributes.getCompilerVersion()) || assumeJava1_3Plus();
    }

    @Deprecated
    protected boolean assumeJava13() {
        return assumeJava1_3Plus() && !assumeJava1_4Plus();
    }

    protected boolean assumeJava1_3Plus() {
        return CompilerAdapterFactory.COMPILER_JAVAC_1_3.equalsIgnoreCase(this.attributes.getCompilerVersion()) || assumeJava1_4Plus();
    }

    @Deprecated
    protected boolean assumeJava14() {
        return assumeJava1_4Plus() && !assumeJava1_5Plus();
    }

    protected boolean assumeJava1_4Plus() {
        return assumeJavaXY(CompilerAdapterFactory.COMPILER_JAVAC_1_4, "1.4") || assumeJava1_5Plus();
    }

    @Deprecated
    protected boolean assumeJava15() {
        return assumeJava1_5Plus() && !assumeJava1_6Plus();
    }

    protected boolean assumeJava1_5Plus() {
        return assumeJavaXY(CompilerAdapterFactory.COMPILER_JAVAC_1_5, JavaEnvUtils.JAVA_1_5) || assumeJava1_6Plus();
    }

    @Deprecated
    protected boolean assumeJava16() {
        return assumeJava1_6Plus() && !assumeJava1_7Plus();
    }

    protected boolean assumeJava1_6Plus() {
        return assumeJavaXY(CompilerAdapterFactory.COMPILER_JAVAC_1_6, JavaEnvUtils.JAVA_1_6) || assumeJava1_7Plus();
    }

    @Deprecated
    protected boolean assumeJava17() {
        return assumeJava1_7Plus() && !assumeJava1_8Plus();
    }

    protected boolean assumeJava1_7Plus() {
        return assumeJavaXY(CompilerAdapterFactory.COMPILER_JAVAC_1_7, JavaEnvUtils.JAVA_1_7) || assumeJava1_8Plus();
    }

    @Deprecated
    protected boolean assumeJava18() {
        return assumeJava1_8Plus() && !assumeJava9Plus();
    }

    protected boolean assumeJava1_8Plus() {
        return assumeJavaXY(CompilerAdapterFactory.COMPILER_JAVAC_1_8, JavaEnvUtils.JAVA_1_8) || assumeJava9Plus();
    }

    @Deprecated
    protected boolean assumeJava19() {
        return assumeJava9();
    }

    @Deprecated
    protected boolean assumeJava9() {
        return assumeJava9Plus() && !assumeJava10Plus();
    }

    protected boolean assumeJava9Plus() {
        return assumeJavaXY(CompilerAdapterFactory.COMPILER_JAVAC_9, JavaEnvUtils.JAVA_9) || assumeJavaXY(CompilerAdapterFactory.COMPILER_JAVAC_9_ALIAS, JavaEnvUtils.JAVA_9) || assumeJava10Plus();
    }

    protected boolean assumeJava10Plus() {
        return CompilerAdapterFactory.COMPILER_JAVAC_10_PLUS.equalsIgnoreCase(this.attributes.getCompilerVersion()) || (JavaEnvUtils.isAtLeastJavaVersion(JavaEnvUtils.JAVA_10) && CompilerAdapterFactory.isJdkCompilerNickname(this.attributes.getCompilerVersion()));
    }

    private boolean assumeJavaXY(String str, String str2) {
        return str.equalsIgnoreCase(this.attributes.getCompilerVersion()) || (JavaEnvUtils.isJavaVersion(str2) && CompilerAdapterFactory.isJdkCompilerNickname(this.attributes.getCompilerVersion()));
    }

    protected Path getBootClassPath() {
        Path path = new Path(this.project);
        Path path2 = this.bootclasspath;
        if (path2 != null) {
            path.append(path2);
        }
        return path.concatSystemBootClasspath("ignore");
    }

    protected String getNoDebugArgument() {
        if (assumeJava1_2Plus()) {
            return "-g:none";
        }
        return null;
    }

    private void setImplicitSourceSwitch(Commandline commandline, String str, String str2) {
        this.attributes.log("", 1);
        this.attributes.log("          WARNING", 1);
        this.attributes.log("", 1);
        this.attributes.log("The -source switch defaults to " + getDefaultSource() + BranchConfig.LOCAL_REPOSITORY, 1);
        this.attributes.log("If you specify -target " + str + " you now must also specify -source " + str2 + BranchConfig.LOCAL_REPOSITORY, 1);
        this.attributes.log("Ant will implicitly add -source " + str2 + " for you.  Please change your build file.", 1);
        commandline.createArgument().setValue("-source");
        commandline.createArgument().setValue(str2);
    }

    private String getDefaultSource() {
        if (assumeJava9Plus()) {
            return "9 in JDK 9";
        }
        if (assumeJava1_8Plus()) {
            return "1.8 in JDK 1.8";
        }
        if (assumeJava1_7Plus()) {
            return "1.7 in JDK 1.7";
        }
        return assumeJava1_5Plus() ? "1.5 in JDK 1.5 and 1.6" : "";
    }

    private boolean mustSetSourceForTarget(String str) {
        if (!assumeJava1_5Plus()) {
            return false;
        }
        if (str.startsWith("1.")) {
            str = str.substring(2);
        }
        return SdkVersion.MINI_VERSION.equals(str) || ExifInterface.GPS_MEASUREMENT_2D.equals(str) || ExifInterface.GPS_MEASUREMENT_3D.equals(str) || "4".equals(str) || (("5".equals(str) || "6".equals(str)) && assumeJava1_7Plus()) || (("7".equals(str) && assumeJava1_8Plus()) || (("8".equals(str) && assumeJava9Plus()) || (JavaEnvUtils.JAVA_9.equals(str) && assumeJava10Plus())));
    }

    private String adjustSourceValue(String str) {
        return ("1.1".equals(str) || "1.2".equals(str)) ? "1.3" : str;
    }
}
