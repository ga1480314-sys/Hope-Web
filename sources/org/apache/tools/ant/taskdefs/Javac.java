package org.apache.tools.ant.taskdefs;

import com.umeng.analytics.pro.bh;
import java.io.File;
import java.io.FileFilter;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.TreeMap;
import java.util.function.Function;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.taskdefs.compilers.CompilerAdapter;
import org.apache.tools.ant.taskdefs.compilers.CompilerAdapterExtension;
import org.apache.tools.ant.taskdefs.compilers.CompilerAdapterFactory;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.GlobPatternMapper;
import org.apache.tools.ant.util.JavaEnvUtils;
import org.apache.tools.ant.util.SourceFileScanner;
import org.apache.tools.ant.util.facade.FacadeTaskHelper;
import org.apache.tools.tar.TarConstants;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class Javac extends MatchingTask {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final String FAIL_MSG = "Compile failed; see the compiler error output for details.";
    private static final char GROUP_END_MARK = '}';
    private static final char GROUP_SEP_MARK = ',';
    private static final char GROUP_START_MARK = '{';
    private static final String MODULE_MARKER = "*";
    private Path bootclasspath;
    private Path compileClasspath;
    private Path compileSourcepath;
    private String debugLevel;
    private File destDir;
    private String encoding;
    private String errorProperty;
    private Path extdirs;
    private FacadeTaskHelper facade;
    private Boolean includeAntRuntime;
    private String memoryInitialSize;
    private String memoryMaximumSize;
    private Path moduleSourcepath;
    private Path modulepath;
    private File nativeHeaderDir;
    private String release;
    private String source;
    private Path src;
    private String targetAttribute;
    private File tmpDir;
    private String updatedProperty;
    private Path upgrademodulepath;
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private static final byte[] PACKAGE_INFO_CLASS_HEADER = {-54, -2, -70, -66, 0, 0, 0, TarConstants.LF_LINK, 0, 7, 7, 0, 5, 7, 0, 6, 1, 0, 10, TarConstants.LF_GNUTYPE_SPARSE, 111, 117, 114, 99, 101, 70, 105, 108, 101, 1, 0, 17, 112, 97, 99, 107, 97, TarConstants.LF_PAX_GLOBAL_EXTENDED_HEADER, 101, 45, 105, 110, 102, 111, 46, 106, 97, 118, 97, 1};
    private static final byte[] PACKAGE_INFO_CLASS_FOOTER = {47, 112, 97, 99, 107, 97, TarConstants.LF_PAX_GLOBAL_EXTENDED_HEADER, 101, 45, 105, 110, 102, 111, 1, 0, 16, 106, 97, 118, 97, 47, 108, 97, 110, TarConstants.LF_PAX_GLOBAL_EXTENDED_HEADER, 47, 79, 98, 106, 101, 99, 116, 2, 0, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 1, 0, 3, 0, 0, 0, 2, 0, 4};
    private boolean debug = false;
    private boolean optimize = false;
    private boolean deprecation = false;
    private boolean depend = false;
    private boolean verbose = false;
    private boolean includeJavaRuntime = false;
    private boolean fork = false;
    private String forkedExecutable = null;
    private boolean nowarn = false;
    protected boolean failOnError = true;
    protected boolean listFiles = false;
    protected File[] compileList = new File[0];
    private Map<String, Long> packageInfos = new HashMap();
    private boolean taskSuccess = true;
    private boolean includeDestClasses = true;
    private CompilerAdapter nestedAdapter = null;
    private boolean createMissingPackageInfoClass = true;

    public Javac() {
        this.facade = null;
        this.facade = new FacadeTaskHelper(assumedJavaVersion());
    }

    private String assumedJavaVersion() {
        if (JavaEnvUtils.isJavaVersion(JavaEnvUtils.JAVA_1_8)) {
            return CompilerAdapterFactory.COMPILER_JAVAC_1_8;
        }
        if (JavaEnvUtils.isJavaVersion(JavaEnvUtils.JAVA_9)) {
            return CompilerAdapterFactory.COMPILER_JAVAC_9;
        }
        return JavaEnvUtils.isAtLeastJavaVersion(JavaEnvUtils.JAVA_10) ? CompilerAdapterFactory.COMPILER_JAVAC_10_PLUS : CompilerAdapterFactory.COMPILER_MODERN;
    }

    public String getDebugLevel() {
        return this.debugLevel;
    }

    public void setDebugLevel(String str) {
        this.debugLevel = str;
    }

    public String getSource() {
        String str = this.source;
        return str != null ? str : getProject().getProperty(MagicNames.BUILD_JAVAC_SOURCE);
    }

    public void setSource(String str) {
        this.source = str;
    }

    public Path createSrc() {
        if (this.src == null) {
            this.src = new Path(getProject());
        }
        return this.src.createPath();
    }

    protected Path recreateSrc() {
        this.src = null;
        return createSrc();
    }

    public void setSrcdir(Path path) {
        Path path2 = this.src;
        if (path2 == null) {
            this.src = path;
        } else {
            path2.append(path);
        }
    }

    public Path getSrcdir() {
        return this.src;
    }

    public void setDestdir(File file) {
        this.destDir = file;
    }

    public File getDestdir() {
        return this.destDir;
    }

    public void setNativeHeaderDir(File file) {
        this.nativeHeaderDir = file;
    }

    public File getNativeHeaderDir() {
        return this.nativeHeaderDir;
    }

    public void setSourcepath(Path path) {
        Path path2 = this.compileSourcepath;
        if (path2 == null) {
            this.compileSourcepath = path;
        } else {
            path2.append(path);
        }
    }

    public Path getSourcepath() {
        return this.compileSourcepath;
    }

    public Path createSourcepath() {
        if (this.compileSourcepath == null) {
            this.compileSourcepath = new Path(getProject());
        }
        return this.compileSourcepath.createPath();
    }

    public void setSourcepathRef(Reference reference) {
        createSourcepath().setRefid(reference);
    }

    public void setModulesourcepath(Path path) {
        Path path2 = this.moduleSourcepath;
        if (path2 == null) {
            this.moduleSourcepath = path;
        } else {
            path2.append(path);
        }
    }

    public Path getModulesourcepath() {
        return this.moduleSourcepath;
    }

    public Path createModulesourcepath() {
        if (this.moduleSourcepath == null) {
            this.moduleSourcepath = new Path(getProject());
        }
        return this.moduleSourcepath.createPath();
    }

    public void setModulesourcepathRef(Reference reference) {
        createModulesourcepath().setRefid(reference);
    }

    public void setClasspath(Path path) {
        Path path2 = this.compileClasspath;
        if (path2 == null) {
            this.compileClasspath = path;
        } else {
            path2.append(path);
        }
    }

    public Path getClasspath() {
        return this.compileClasspath;
    }

    public Path createClasspath() {
        if (this.compileClasspath == null) {
            this.compileClasspath = new Path(getProject());
        }
        return this.compileClasspath.createPath();
    }

    public void setClasspathRef(Reference reference) {
        createClasspath().setRefid(reference);
    }

    public void setModulepath(Path path) {
        Path path2 = this.modulepath;
        if (path2 == null) {
            this.modulepath = path;
        } else {
            path2.append(path);
        }
    }

    public Path getModulepath() {
        return this.modulepath;
    }

    public Path createModulepath() {
        if (this.modulepath == null) {
            this.modulepath = new Path(getProject());
        }
        return this.modulepath.createPath();
    }

    public void setModulepathRef(Reference reference) {
        createModulepath().setRefid(reference);
    }

    public void setUpgrademodulepath(Path path) {
        Path path2 = this.upgrademodulepath;
        if (path2 == null) {
            this.upgrademodulepath = path;
        } else {
            path2.append(path);
        }
    }

    public Path getUpgrademodulepath() {
        return this.upgrademodulepath;
    }

    public Path createUpgrademodulepath() {
        if (this.upgrademodulepath == null) {
            this.upgrademodulepath = new Path(getProject());
        }
        return this.upgrademodulepath.createPath();
    }

    public void setUpgrademodulepathRef(Reference reference) {
        createUpgrademodulepath().setRefid(reference);
    }

    public void setBootclasspath(Path path) {
        Path path2 = this.bootclasspath;
        if (path2 == null) {
            this.bootclasspath = path;
        } else {
            path2.append(path);
        }
    }

    public Path getBootclasspath() {
        return this.bootclasspath;
    }

    public Path createBootclasspath() {
        if (this.bootclasspath == null) {
            this.bootclasspath = new Path(getProject());
        }
        return this.bootclasspath.createPath();
    }

    public void setBootClasspathRef(Reference reference) {
        createBootclasspath().setRefid(reference);
    }

    public void setExtdirs(Path path) {
        Path path2 = this.extdirs;
        if (path2 == null) {
            this.extdirs = path;
        } else {
            path2.append(path);
        }
    }

    public Path getExtdirs() {
        return this.extdirs;
    }

    public Path createExtdirs() {
        if (this.extdirs == null) {
            this.extdirs = new Path(getProject());
        }
        return this.extdirs.createPath();
    }

    public void setListfiles(boolean z) {
        this.listFiles = z;
    }

    public boolean getListfiles() {
        return this.listFiles;
    }

    public void setFailonerror(boolean z) {
        this.failOnError = z;
    }

    public void setProceed(boolean z) {
        this.failOnError = !z;
    }

    public boolean getFailonerror() {
        return this.failOnError;
    }

    public void setDeprecation(boolean z) {
        this.deprecation = z;
    }

    public boolean getDeprecation() {
        return this.deprecation;
    }

    public void setMemoryInitialSize(String str) {
        this.memoryInitialSize = str;
    }

    public String getMemoryInitialSize() {
        return this.memoryInitialSize;
    }

    public void setMemoryMaximumSize(String str) {
        this.memoryMaximumSize = str;
    }

    public String getMemoryMaximumSize() {
        return this.memoryMaximumSize;
    }

    public void setEncoding(String str) {
        this.encoding = str;
    }

    public String getEncoding() {
        return this.encoding;
    }

    public void setDebug(boolean z) {
        this.debug = z;
    }

    public boolean getDebug() {
        return this.debug;
    }

    public void setOptimize(boolean z) {
        this.optimize = z;
    }

    public boolean getOptimize() {
        return this.optimize;
    }

    public void setDepend(boolean z) {
        this.depend = z;
    }

    public boolean getDepend() {
        return this.depend;
    }

    public void setVerbose(boolean z) {
        this.verbose = z;
    }

    public boolean getVerbose() {
        return this.verbose;
    }

    public void setTarget(String str) {
        this.targetAttribute = str;
    }

    public String getTarget() {
        String str = this.targetAttribute;
        return str != null ? str : getProject().getProperty(MagicNames.BUILD_JAVAC_TARGET);
    }

    public void setRelease(String str) {
        this.release = str;
    }

    public String getRelease() {
        return this.release;
    }

    public void setIncludeantruntime(boolean z) {
        this.includeAntRuntime = Boolean.valueOf(z);
    }

    public boolean getIncludeantruntime() {
        Boolean bool = this.includeAntRuntime;
        return bool == null || bool.booleanValue();
    }

    public void setIncludejavaruntime(boolean z) {
        this.includeJavaRuntime = z;
    }

    public boolean getIncludejavaruntime() {
        return this.includeJavaRuntime;
    }

    public void setFork(boolean z) {
        this.fork = z;
    }

    public void setExecutable(String str) {
        this.forkedExecutable = str;
    }

    public String getExecutable() {
        return this.forkedExecutable;
    }

    public boolean isForkedJavac() {
        return this.fork || CompilerAdapterFactory.isForkedJavac(getCompiler());
    }

    public String getJavacExecutable() {
        if (this.forkedExecutable == null && isForkedJavac()) {
            this.forkedExecutable = getSystemJavac();
        } else if (this.forkedExecutable != null && !isForkedJavac()) {
            this.forkedExecutable = null;
        }
        return this.forkedExecutable;
    }

    public void setNowarn(boolean z) {
        this.nowarn = z;
    }

    public boolean getNowarn() {
        return this.nowarn;
    }

    public ImplementationSpecificArgument createCompilerArg() {
        ImplementationSpecificArgument implementationSpecificArgument = new ImplementationSpecificArgument();
        this.facade.addImplementationArgument(implementationSpecificArgument);
        return implementationSpecificArgument;
    }

    public String[] getCurrentCompilerArgs() {
        String explicitChoice = this.facade.getExplicitChoice();
        try {
            this.facade.setImplementation(getCompiler());
            String[] args = this.facade.getArgs();
            String altCompilerName = getAltCompilerName(this.facade.getImplementation());
            if (args.length == 0 && altCompilerName != null) {
                this.facade.setImplementation(altCompilerName);
                args = this.facade.getArgs();
            }
            return args;
        } finally {
            this.facade.setImplementation(explicitChoice);
        }
    }

    private String getAltCompilerName(String str) {
        if (CompilerAdapterFactory.isModernJdkCompiler(str)) {
            return CompilerAdapterFactory.COMPILER_MODERN;
        }
        if (CompilerAdapterFactory.isClassicJdkCompiler(str)) {
            return CompilerAdapterFactory.COMPILER_CLASSIC;
        }
        if (CompilerAdapterFactory.COMPILER_MODERN.equalsIgnoreCase(str)) {
            String strAssumedJavaVersion = assumedJavaVersion();
            if (CompilerAdapterFactory.isModernJdkCompiler(strAssumedJavaVersion)) {
                return strAssumedJavaVersion;
            }
        }
        if (CompilerAdapterFactory.COMPILER_CLASSIC.equalsIgnoreCase(str)) {
            return assumedJavaVersion();
        }
        if (CompilerAdapterFactory.isForkedJavac(str)) {
            return assumedJavaVersion();
        }
        return null;
    }

    public void setTempdir(File file) {
        this.tmpDir = file;
    }

    public File getTempdir() {
        return this.tmpDir;
    }

    public void setUpdatedProperty(String str) {
        this.updatedProperty = str;
    }

    public void setErrorProperty(String str) {
        this.errorProperty = str;
    }

    public void setIncludeDestClasses(boolean z) {
        this.includeDestClasses = z;
    }

    public boolean isIncludeDestClasses() {
        return this.includeDestClasses;
    }

    public boolean getTaskSuccess() {
        return this.taskSuccess;
    }

    public Path createCompilerClasspath() {
        return this.facade.getImplementationClasspath(getProject());
    }

    public void add(CompilerAdapter compilerAdapter) {
        if (this.nestedAdapter != null) {
            throw new BuildException("Can't have more than one compiler adapter");
        }
        this.nestedAdapter = compilerAdapter;
    }

    public void setCreateMissingPackageInfoClass(boolean z) {
        this.createMissingPackageInfoClass = z;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        checkParameters();
        resetFileLists();
        if (hasPath(this.src)) {
            collectFileListFromSourcePath();
        } else {
            collectFileListFromModulePath();
        }
        compile();
        if (this.updatedProperty == null || !this.taskSuccess || this.compileList.length == 0) {
            return;
        }
        getProject().setNewProperty(this.updatedProperty, "true");
    }

    protected void resetFileLists() {
        this.compileList = new File[0];
        this.packageInfos = new HashMap();
    }

    protected void scanDir(File file, File file2, String[] strArr) {
        GlobPatternMapper globPatternMapper = new GlobPatternMapper();
        for (String str : findSupportedFileExtensions()) {
            globPatternMapper.setFrom(str);
            globPatternMapper.setTo("*.class");
            File[] fileArrRestrictAsFiles = new SourceFileScanner(this).restrictAsFiles(strArr, file, file2, globPatternMapper);
            if (fileArrRestrictAsFiles.length > 0) {
                lookForPackageInfos(file, fileArrRestrictAsFiles);
                File[] fileArr = this.compileList;
                File[] fileArr2 = new File[fileArr.length + fileArrRestrictAsFiles.length];
                System.arraycopy(fileArr, 0, fileArr2, 0, fileArr.length);
                System.arraycopy(fileArrRestrictAsFiles, 0, fileArr2, this.compileList.length, fileArrRestrictAsFiles.length);
                this.compileList = fileArr2;
            }
        }
    }

    private void collectFileListFromSourcePath() {
        for (String str : this.src.list()) {
            File fileResolveFile = getProject().resolveFile(str);
            if (!fileResolveFile.exists()) {
                throw new BuildException("srcdir \"" + fileResolveFile.getPath() + "\" does not exist!", getLocation());
            }
            DirectoryScanner directoryScanner = getDirectoryScanner(fileResolveFile);
            File file = this.destDir;
            if (file == null) {
                file = fileResolveFile;
            }
            scanDir(fileResolveFile, file, directoryScanner.getIncludedFiles());
        }
    }

    private void collectFileListFromModulePath() {
        FileUtils fileUtils = FileUtils.getFileUtils();
        for (String str : this.moduleSourcepath.list()) {
            boolean z = false;
            for (Map.Entry<String, Collection<File>> entry : resolveModuleSourcePathElement(getProject().getBaseDir(), str).entrySet()) {
                String key = entry.getKey();
                for (File file : entry.getValue()) {
                    if (file.exists()) {
                        scanDir(file, fileUtils.resolveFile(this.destDir, key), getDirectoryScanner(file).getIncludedFiles());
                        z = true;
                    }
                }
            }
            if (!z) {
                throw new BuildException("modulesourcepath \"" + str + "\" does not exist!", getLocation());
            }
        }
    }

    private String[] findSupportedFileExtensions() {
        String compiler = getCompiler();
        CompilerAdapter compiler2 = this.nestedAdapter;
        if (compiler2 == null) {
            compiler2 = CompilerAdapterFactory.getCompiler(compiler, this, createCompilerClasspath());
        }
        String[] supportedFileExtensions = compiler2 instanceof CompilerAdapterExtension ? ((CompilerAdapterExtension) compiler2).getSupportedFileExtensions() : null;
        if (supportedFileExtensions == null) {
            supportedFileExtensions = new String[]{"java"};
        }
        for (int i = 0; i < supportedFileExtensions.length; i++) {
            if (!supportedFileExtensions[i].startsWith("*.")) {
                supportedFileExtensions[i] = "*." + supportedFileExtensions[i];
            }
        }
        return supportedFileExtensions;
    }

    public File[] getFileList() {
        return this.compileList;
    }

    protected boolean isJdkCompiler(String str) {
        return CompilerAdapterFactory.isJdkCompiler(str);
    }

    protected String getSystemJavac() {
        return JavaEnvUtils.getJdkExecutable("javac");
    }

    public void setCompiler(String str) {
        this.facade.setImplementation(str);
    }

    public String getCompiler() {
        String compilerVersion = getCompilerVersion();
        if (!this.fork) {
            return compilerVersion;
        }
        if (isJdkCompiler(compilerVersion)) {
            return CompilerAdapterFactory.COMPILER_EXTJAVAC;
        }
        log("Since compiler setting isn't classic or modern, ignoring fork setting.", 1);
        return compilerVersion;
    }

    public String getCompilerVersion() {
        this.facade.setMagicValue(getProject().getProperty("build.compiler"));
        return this.facade.getImplementation();
    }

    protected void checkParameters() throws BuildException {
        if (hasPath(this.src)) {
            if (hasPath(this.moduleSourcepath)) {
                throw new BuildException("modulesourcepath cannot be combined with srcdir attribute!", getLocation());
            }
        } else if (hasPath(this.moduleSourcepath)) {
            if (hasPath(this.src) || hasPath(this.compileSourcepath)) {
                throw new BuildException("modulesourcepath cannot be combined with srcdir or sourcepath !", getLocation());
            }
            if (this.destDir == null) {
                throw new BuildException("modulesourcepath requires destdir attribute to be set!", getLocation());
            }
        } else {
            throw new BuildException("either srcdir or modulesourcepath attribute must be set!", getLocation());
        }
        File file = this.destDir;
        if (file != null && !file.isDirectory()) {
            throw new BuildException("destination directory \"" + this.destDir + "\" does not exist or is not a directory", getLocation());
        }
        if (this.includeAntRuntime == null && getProject().getProperty(MagicNames.BUILD_SYSCLASSPATH) == null) {
            log(getLocation() + "warning: 'includeantruntime' was not set, defaulting to build.sysclasspath=last; set to false for repeatable builds", 1);
        }
    }

    protected void compile() {
        String compiler = getCompiler();
        if (this.compileList.length > 0) {
            log("Compiling " + this.compileList.length + " source file" + (this.compileList.length == 1 ? "" : bh.aE) + (this.destDir != null ? " to " + this.destDir : ""));
            if (this.listFiles) {
                for (File file : this.compileList) {
                    log(file.getAbsolutePath());
                }
            }
            CompilerAdapter compiler2 = this.nestedAdapter;
            if (compiler2 == null) {
                compiler2 = CompilerAdapterFactory.getCompiler(compiler, this, createCompilerClasspath());
            }
            compiler2.setJavac(this);
            if (compiler2.execute()) {
                if (this.createMissingPackageInfoClass) {
                    try {
                        File fileResolveFile = this.destDir;
                        if (fileResolveFile == null) {
                            fileResolveFile = getProject().resolveFile(this.src.list()[0]);
                        }
                        generateMissingPackageInfoClasses(fileResolveFile);
                        return;
                    } catch (IOException e) {
                        throw new BuildException(e, getLocation());
                    }
                }
                return;
            }
            this.taskSuccess = false;
            if (this.errorProperty != null) {
                getProject().setNewProperty(this.errorProperty, "true");
            }
            if (this.failOnError) {
                throw new BuildException(FAIL_MSG, getLocation());
            }
            log(FAIL_MSG, 0);
        }
    }

    public class ImplementationSpecificArgument extends org.apache.tools.ant.util.facade.ImplementationSpecificArgument {
        public ImplementationSpecificArgument() {
        }

        public void setCompiler(String str) {
            super.setImplementation(str);
        }
    }

    private void lookForPackageInfos(File file, File[] fileArr) {
        for (File file2 : fileArr) {
            if ("package-info.java".equals(file2.getName())) {
                String strReplace = FILE_UTILS.removeLeadingPath(file, file2).replace(File.separatorChar, FastIgnoreRule.PATH_SEPARATOR);
                if (!strReplace.endsWith("/package-info.java")) {
                    log("anomalous package-info.java path: " + strReplace, 1);
                } else {
                    this.packageInfos.put(strReplace.substring(0, strReplace.length() - 18), Long.valueOf(file2.lastModified()));
                }
            }
        }
    }

    private void generateMissingPackageInfoClasses(File file) throws IOException {
        for (Map.Entry<String, Long> entry : this.packageInfos.entrySet()) {
            String key = entry.getKey();
            Long value = entry.getValue();
            File file2 = new File(file, key.replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar));
            file2.mkdirs();
            File file3 = new File(file2, "package-info.class");
            if (!file3.isFile() || file3.lastModified() < value.longValue()) {
                log("Creating empty " + file3);
                OutputStream outputStreamNewOutputStream = Files.newOutputStream(file3.toPath(), new OpenOption[0]);
                try {
                    outputStreamNewOutputStream.write(PACKAGE_INFO_CLASS_HEADER);
                    byte[] bytes = key.getBytes(StandardCharsets.UTF_8);
                    byte length = (byte) (bytes.length + 13);
                    outputStreamNewOutputStream.write(length / 256);
                    outputStreamNewOutputStream.write(length % 256);
                    outputStreamNewOutputStream.write(bytes);
                    outputStreamNewOutputStream.write(PACKAGE_INFO_CLASS_FOOTER);
                    if (outputStreamNewOutputStream != null) {
                        outputStreamNewOutputStream.close();
                    }
                } catch (Throwable th) {
                    if (outputStreamNewOutputStream != null) {
                        try {
                            outputStreamNewOutputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            }
        }
    }

    private static boolean hasPath(Path path) {
        return (path == null || path.isEmpty()) ? false : true;
    }

    private static Map<String, Collection<File>> resolveModuleSourcePathElement(File file, String str) {
        TreeMap treeMap = new TreeMap();
        Iterator<? extends CharSequence> it = expandGroups(str).iterator();
        while (it.hasNext()) {
            findModules(file, it.next().toString(), treeMap);
        }
        return treeMap;
    }

    private static Collection<? extends CharSequence> expandGroups(CharSequence charSequence) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(new StringBuilder());
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < charSequence.length()) {
            char cCharAt = charSequence.charAt(i);
            if (cCharAt == '{') {
                int groupEndIndex = getGroupEndIndex(charSequence, i);
                if (groupEndIndex < 0) {
                    throw new BuildException(String.format("Unclosed group %s, starting at: %d", charSequence, Integer.valueOf(i)));
                }
                Collection<? extends CharSequence> collectionResolveGroup = resolveGroup(charSequence.subSequence(i + 1, groupEndIndex));
                int size = collectionResolveGroup.size();
                if (size != 0) {
                    if (size == 1) {
                        sb.append(collectionResolveGroup.iterator().next());
                    } else {
                        ArrayList arrayList2 = new ArrayList(arrayList.size() * collectionResolveGroup.size());
                        for (CharSequence charSequence2 : collectionResolveGroup) {
                            Iterator it = arrayList.iterator();
                            while (it.hasNext()) {
                                arrayList2.add(new StringBuilder((CharSequence) it.next()).append((CharSequence) sb).append(charSequence2));
                            }
                        }
                        sb = new StringBuilder();
                        arrayList = arrayList2;
                    }
                }
                i = groupEndIndex;
            } else {
                sb.append(cCharAt);
            }
            i++;
        }
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            ((StringBuilder) it2.next()).append((CharSequence) sb);
        }
        return arrayList;
    }

    private static Collection<? extends CharSequence> resolveGroup(CharSequence charSequence) {
        ArrayList arrayList = new ArrayList();
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < charSequence.length(); i3++) {
            char cCharAt = charSequence.charAt(i3);
            if (cCharAt != ',') {
                if (cCharAt == '{') {
                    i2++;
                } else if (cCharAt == '}') {
                    i2--;
                }
            } else if (i2 == 0) {
                arrayList.addAll(expandGroups(charSequence.subSequence(i, i3)));
                i = i3 + 1;
            }
        }
        arrayList.addAll(expandGroups(charSequence.subSequence(i, charSequence.length())));
        return arrayList;
    }

    private static int getGroupEndIndex(CharSequence charSequence, int i) {
        int i2 = 0;
        while (i < charSequence.length()) {
            char cCharAt = charSequence.charAt(i);
            if (cCharAt == '{') {
                i2++;
            } else if (cCharAt == '}' && (i2 = i2 - 1) == 0) {
                return i;
            }
            i++;
        }
        return -1;
    }

    private static void findModules(File file, String str, Map<String, Collection<File>> map) {
        String strReplace = str.replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar).replace('\\', File.separatorChar);
        int iIndexOf = strReplace.indexOf("*");
        if (iIndexOf == -1) {
            findModules(file, strReplace, null, map);
            return;
        }
        if (iIndexOf == 0) {
            throw new BuildException("The modulesourcepath entry must be a folder.");
        }
        int i = iIndexOf + 1;
        if (strReplace.charAt(iIndexOf - 1) != File.separatorChar) {
            throw new BuildException("The module mark must be preceded by separator");
        }
        if (i < strReplace.length() && strReplace.charAt(i) != File.separatorChar) {
            throw new BuildException("The module mark must be followed by separator");
        }
        if (strReplace.indexOf("*", i) != -1) {
            throw new BuildException("The modulesourcepath entry must contain at most one module mark");
        }
        findModules(file, strReplace.substring(0, iIndexOf), i != strReplace.length() ? strReplace.substring(i + 1) : null, map);
    }

    private static void findModules(File file, String str, String str2, Map<String, Collection<File>> map) {
        File fileResolveFile = FileUtils.getFileUtils().resolveFile(file, str);
        if (fileResolveFile.isDirectory()) {
            for (File file2 : fileResolveFile.listFiles(new FileFilter() { // from class: org.apache.tools.ant.taskdefs.Javac$$ExternalSyntheticLambda0
                @Override // java.io.FileFilter
                public final boolean accept(File file3) {
                    return file3.isDirectory();
                }
            })) {
                String name = file2.getName();
                if (str2 != null) {
                    file2 = new File(file2, str2);
                }
                map.computeIfAbsent(name, new Function() { // from class: org.apache.tools.ant.taskdefs.Javac$$ExternalSyntheticLambda1
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return Javac.lambda$findModules$0((String) obj);
                    }
                }).add(file2);
            }
        }
    }

    static /* synthetic */ Collection lambda$findModules$0(String str) {
        return new ArrayList();
    }
}
