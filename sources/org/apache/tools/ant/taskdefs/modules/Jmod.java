package org.apache.tools.ant.taskdefs.modules;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.PrintStream;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Predicate;
import java.util.function.Supplier;
import java.util.spi.ToolProvider;
import kotlin.UByte$$ExternalSyntheticBackport0;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.ModuleVersion;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.types.resources.Union;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.MergingMapper;
import org.apache.tools.ant.util.ResourceUtils;

/* JADX INFO: loaded from: classes2.dex */
public class Jmod extends Task {
    private Path classpath;
    private Path commandPath;
    private Path configPath;
    private String hashModulesPattern;
    private Path headerPath;
    private File jmodFile;
    private Path legalPath;
    private String mainClass;
    private Path manPath;
    private Path modulePath;
    private ModuleVersion moduleVersion;
    private Path nativeLibPath;
    private String platform;
    private String version;
    private boolean resolveByDefault = true;
    private final List<ResolutionWarningSpec> moduleWarnings = new ArrayList();

    public File getDestFile() {
        return this.jmodFile;
    }

    public void setDestFile(File file) {
        this.jmodFile = file;
    }

    public Path createClasspath() {
        if (this.classpath == null) {
            this.classpath = new Path(getProject());
        }
        return this.classpath.createPath();
    }

    public Path getClasspath() {
        return this.classpath;
    }

    public void setClasspath(Path path) {
        Path path2 = this.classpath;
        if (path2 == null) {
            this.classpath = path;
        } else {
            path2.append(path);
        }
    }

    public void setClasspathRef(Reference reference) {
        createClasspath().setRefid(reference);
    }

    public Path createModulePath() {
        if (this.modulePath == null) {
            this.modulePath = new Path(getProject());
        }
        return this.modulePath.createPath();
    }

    public Path getModulePath() {
        return this.modulePath;
    }

    public void setModulePath(Path path) {
        Path path2 = this.modulePath;
        if (path2 == null) {
            this.modulePath = path;
        } else {
            path2.append(path);
        }
    }

    public void setModulePathRef(Reference reference) {
        createModulePath().setRefid(reference);
    }

    public Path createCommandPath() {
        if (this.commandPath == null) {
            this.commandPath = new Path(getProject());
        }
        return this.commandPath.createPath();
    }

    public Path getCommandPath() {
        return this.commandPath;
    }

    public void setCommandPath(Path path) {
        Path path2 = this.commandPath;
        if (path2 == null) {
            this.commandPath = path;
        } else {
            path2.append(path);
        }
    }

    public void setCommandPathRef(Reference reference) {
        createCommandPath().setRefid(reference);
    }

    public Path createConfigPath() {
        if (this.configPath == null) {
            this.configPath = new Path(getProject());
        }
        return this.configPath.createPath();
    }

    public Path getConfigPath() {
        return this.configPath;
    }

    public void setConfigPath(Path path) {
        Path path2 = this.configPath;
        if (path2 == null) {
            this.configPath = path;
        } else {
            path2.append(path);
        }
    }

    public void setConfigPathRef(Reference reference) {
        createConfigPath().setRefid(reference);
    }

    public Path createHeaderPath() {
        if (this.headerPath == null) {
            this.headerPath = new Path(getProject());
        }
        return this.headerPath.createPath();
    }

    public Path getHeaderPath() {
        return this.headerPath;
    }

    public void setHeaderPath(Path path) {
        Path path2 = this.headerPath;
        if (path2 == null) {
            this.headerPath = path;
        } else {
            path2.append(path);
        }
    }

    public void setHeaderPathRef(Reference reference) {
        createHeaderPath().setRefid(reference);
    }

    public Path createLegalPath() {
        if (this.legalPath == null) {
            this.legalPath = new Path(getProject());
        }
        return this.legalPath.createPath();
    }

    public Path getLegalPath() {
        return this.legalPath;
    }

    public void setLegalPath(Path path) {
        Path path2 = this.legalPath;
        if (path2 == null) {
            this.legalPath = path;
        } else {
            path2.append(path);
        }
    }

    public void setLegalPathRef(Reference reference) {
        createLegalPath().setRefid(reference);
    }

    public Path createNativeLibPath() {
        if (this.nativeLibPath == null) {
            this.nativeLibPath = new Path(getProject());
        }
        return this.nativeLibPath.createPath();
    }

    public Path getNativeLibPath() {
        return this.nativeLibPath;
    }

    public void setNativeLibPath(Path path) {
        Path path2 = this.nativeLibPath;
        if (path2 == null) {
            this.nativeLibPath = path;
        } else {
            path2.append(path);
        }
    }

    public void setNativeLibPathRef(Reference reference) {
        createNativeLibPath().setRefid(reference);
    }

    public Path createManPath() {
        if (this.manPath == null) {
            this.manPath = new Path(getProject());
        }
        return this.manPath.createPath();
    }

    public Path getManPath() {
        return this.manPath;
    }

    public void setManPath(Path path) {
        Path path2 = this.manPath;
        if (path2 == null) {
            this.manPath = path;
        } else {
            path2.append(path);
        }
    }

    public void setManPathRef(Reference reference) {
        createManPath().setRefid(reference);
    }

    public ModuleVersion createVersion() {
        if (this.moduleVersion != null) {
            throw new BuildException("No more than one <moduleVersion> element is allowed.", getLocation());
        }
        ModuleVersion moduleVersion = new ModuleVersion();
        this.moduleVersion = moduleVersion;
        return moduleVersion;
    }

    public String getVersion() {
        return this.version;
    }

    public void setVersion(String str) {
        this.version = str;
    }

    public String getMainClass() {
        return this.mainClass;
    }

    public void setMainClass(String str) {
        this.mainClass = str;
    }

    public String getPlatform() {
        return this.platform;
    }

    public void setPlatform(String str) {
        this.platform = str;
    }

    public String getHashModulesPattern() {
        return this.hashModulesPattern;
    }

    public void setHashModulesPattern(String str) {
        this.hashModulesPattern = str;
    }

    public boolean getResolveByDefault() {
        return this.resolveByDefault;
    }

    public void setResolveByDefault(boolean z) {
        this.resolveByDefault = z;
    }

    public ResolutionWarningSpec createModuleWarning() {
        ResolutionWarningSpec resolutionWarningSpec = new ResolutionWarningSpec();
        this.moduleWarnings.add(resolutionWarningSpec);
        return resolutionWarningSpec;
    }

    public void setModuleWarnings(String str) {
        for (String str2 : str.split(",")) {
            this.moduleWarnings.add(new ResolutionWarningSpec(str2));
        }
    }

    public static class ResolutionWarningReason extends EnumeratedAttribute {
        public static final String DEPRECATED = "deprecated";
        public static final String INCUBATING = "incubating";
        public static final String LEAVING = "leaving";
        private static final Map<String, String> VALUES_TO_OPTIONS;

        static {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            linkedHashMap.put(DEPRECATED, DEPRECATED);
            linkedHashMap.put(LEAVING, "deprecated-for-removal");
            linkedHashMap.put(INCUBATING, INCUBATING);
            VALUES_TO_OPTIONS = Collections.unmodifiableMap(linkedHashMap);
        }

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return (String[]) VALUES_TO_OPTIONS.keySet().toArray(new String[0]);
        }

        String toCommandLineOption() {
            return VALUES_TO_OPTIONS.get(getValue());
        }

        public static ResolutionWarningReason valueOf(String str) {
            return (ResolutionWarningReason) getInstance(ResolutionWarningReason.class, str);
        }
    }

    public class ResolutionWarningSpec {
        private ResolutionWarningReason reason;

        public ResolutionWarningSpec() {
        }

        public ResolutionWarningSpec(String str) {
            setReason(ResolutionWarningReason.valueOf(str));
        }

        public ResolutionWarningReason getReason() {
            return this.reason;
        }

        public void setReason(ResolutionWarningReason resolutionWarningReason) {
            this.reason = resolutionWarningReason;
        }

        public void validate() {
            if (this.reason == null) {
                throw new BuildException("reason attribute is required", Jmod.this.getLocation());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean isRegularFile(Resource resource) {
        return resource.isExists() && !resource.isDirectory();
    }

    private void checkDirPaths() {
        Path path = this.modulePath;
        if (path != null && path.stream().anyMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.modules.Jmod$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Jmod.isRegularFile((Resource) obj);
            }
        })) {
            throw new BuildException("ModulePath must contain only directories.", getLocation());
        }
        Path path2 = this.commandPath;
        if (path2 != null && path2.stream().anyMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.modules.Jmod$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Jmod.isRegularFile((Resource) obj);
            }
        })) {
            throw new BuildException("CommandPath must contain only directories.", getLocation());
        }
        Path path3 = this.configPath;
        if (path3 != null && path3.stream().anyMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.modules.Jmod$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Jmod.isRegularFile((Resource) obj);
            }
        })) {
            throw new BuildException("ConfigPath must contain only directories.", getLocation());
        }
        Path path4 = this.headerPath;
        if (path4 != null && path4.stream().anyMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.modules.Jmod$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Jmod.isRegularFile((Resource) obj);
            }
        })) {
            throw new BuildException("HeaderPath must contain only directories.", getLocation());
        }
        Path path5 = this.legalPath;
        if (path5 != null && path5.stream().anyMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.modules.Jmod$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Jmod.isRegularFile((Resource) obj);
            }
        })) {
            throw new BuildException("LegalPath must contain only directories.", getLocation());
        }
        Path path6 = this.nativeLibPath;
        if (path6 != null && path6.stream().anyMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.modules.Jmod$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Jmod.isRegularFile((Resource) obj);
            }
        })) {
            throw new BuildException("NativeLibPath must contain only directories.", getLocation());
        }
        Path path7 = this.manPath;
        if (path7 != null && path7.stream().anyMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.modules.Jmod$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Jmod.isRegularFile((Resource) obj);
            }
        })) {
            throw new BuildException("ManPath must contain only directories.", getLocation());
        }
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if (this.jmodFile == null) {
            throw new BuildException("Destination file is required.", getLocation());
        }
        Path path = this.classpath;
        if (path == null) {
            throw new BuildException("Classpath is required.", getLocation());
        }
        if (path.stream().noneMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.modules.Jmod$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((Resource) obj).isExists();
            }
        })) {
            throw new BuildException("Classpath must contain at least one entry which exists.", getLocation());
        }
        if (this.version != null && this.moduleVersion != null) {
            throw new BuildException("version attribute and nested <version> element cannot both be present.", getLocation());
        }
        String str = this.hashModulesPattern;
        if (str != null && !str.isEmpty() && this.modulePath == null) {
            throw new BuildException("hashModulesPattern requires a module path, since it will generate hashes of the other modules which depend on the module being created.", getLocation());
        }
        checkDirPaths();
        Path[] pathArr = {this.classpath, this.modulePath, this.commandPath, this.configPath, this.headerPath, this.legalPath, this.nativeLibPath, this.manPath};
        Union union = new Union(getProject());
        for (int i = 0; i < 8; i++) {
            Path path2 = pathArr[i];
            if (path2 != null) {
                for (String str2 : path2.list()) {
                    File file = new File(str2);
                    if (file.isDirectory()) {
                        log("Will compare timestamp of all files in \"" + file + "\" with timestamp of " + this.jmodFile, 3);
                        FileSet fileSet = new FileSet();
                        fileSet.setDir(file);
                        union.add(fileSet);
                    } else {
                        log("Will compare timestamp of \"" + file + "\" with timestamp of " + this.jmodFile, 3);
                        union.add(new FileResource(file));
                    }
                }
            }
        }
        if (ResourceUtils.selectOutOfDateSources(this, union, new MergingMapper(this.jmodFile.toString()), getProject(), FileUtils.getFileUtils().getFileTimestampGranularity()).isEmpty()) {
            log("Skipping jmod creation, since \"" + this.jmodFile + "\" is already newer than all files in paths.", 3);
            return;
        }
        Collection<String> collectionBuildJmodArgs = buildJmodArgs();
        try {
            log("Deleting " + this.jmodFile + " if it exists.", 3);
            Files.deleteIfExists(this.jmodFile.toPath());
            ToolProvider toolProvider = (ToolProvider) ToolProvider.findFirst("jmod").orElseThrow(new Supplier() { // from class: org.apache.tools.ant.taskdefs.modules.Jmod$$ExternalSyntheticLambda2
                @Override // java.util.function.Supplier
                public final Object get() {
                    return this.f$0.m2092lambda$execute$0$orgapachetoolsanttaskdefsmodulesJmod();
                }
            });
            log("Executing: jmod " + UByte$$ExternalSyntheticBackport0.m(StringUtils.SPACE, collectionBuildJmodArgs), 3);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
            PrintStream printStream = new PrintStream(byteArrayOutputStream);
            try {
                PrintStream printStream2 = new PrintStream(byteArrayOutputStream2);
                try {
                    int iRun = toolProvider.run(printStream, printStream2, (String[]) collectionBuildJmodArgs.toArray(new String[0]));
                    printStream2.close();
                    printStream.close();
                    if (iRun != 0) {
                        StringBuilder sb = new StringBuilder("jmod failed (exit code ");
                        sb.append(iRun).append(")");
                        if (byteArrayOutputStream.size() > 0) {
                            sb.append(", output is: ").append(byteArrayOutputStream);
                        }
                        if (byteArrayOutputStream2.size() > 0) {
                            sb.append(", error output is: ").append(byteArrayOutputStream2);
                        }
                        throw new BuildException(sb.toString(), getLocation());
                    }
                    log("Created " + this.jmodFile.getAbsolutePath(), 2);
                } catch (Throwable th) {
                    try {
                        printStream2.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                try {
                    printStream.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
                throw th3;
            }
        } catch (IOException e) {
            throw new BuildException("Could not remove old file \"" + this.jmodFile + "\": " + e, e, getLocation());
        }
    }

    /* JADX INFO: renamed from: lambda$execute$0$org-apache-tools-ant-taskdefs-modules-Jmod, reason: not valid java name */
    /* synthetic */ BuildException m2092lambda$execute$0$orgapachetoolsanttaskdefsmodulesJmod() {
        return new BuildException("jmod tool not found in JDK.", getLocation());
    }

    private Collection<String> buildJmodArgs() {
        ArrayList arrayList = new ArrayList();
        arrayList.add("create");
        arrayList.add("--class-path");
        arrayList.add(this.classpath.toString());
        Path path = this.modulePath;
        if (path != null && !path.isEmpty()) {
            arrayList.add("--module-path");
            arrayList.add(this.modulePath.toString());
        }
        Path path2 = this.commandPath;
        if (path2 != null && !path2.isEmpty()) {
            arrayList.add("--cmds");
            arrayList.add(this.commandPath.toString());
        }
        Path path3 = this.configPath;
        if (path3 != null && !path3.isEmpty()) {
            arrayList.add("--config");
            arrayList.add(this.configPath.toString());
        }
        Path path4 = this.headerPath;
        if (path4 != null && !path4.isEmpty()) {
            arrayList.add("--header-files");
            arrayList.add(this.headerPath.toString());
        }
        Path path5 = this.legalPath;
        if (path5 != null && !path5.isEmpty()) {
            arrayList.add("--legal-notices");
            arrayList.add(this.legalPath.toString());
        }
        Path path6 = this.nativeLibPath;
        if (path6 != null && !path6.isEmpty()) {
            arrayList.add("--libs");
            arrayList.add(this.nativeLibPath.toString());
        }
        Path path7 = this.manPath;
        if (path7 != null && !path7.isEmpty()) {
            arrayList.add("--man-pages");
            arrayList.add(this.manPath.toString());
        }
        ModuleVersion moduleVersion = this.moduleVersion;
        String moduleVersionString = moduleVersion != null ? moduleVersion.toModuleVersionString() : this.version;
        if (moduleVersionString != null && !moduleVersionString.isEmpty()) {
            arrayList.add("--module-version");
            arrayList.add(moduleVersionString);
        }
        String str = this.mainClass;
        if (str != null && !str.isEmpty()) {
            arrayList.add("--main-class");
            arrayList.add(this.mainClass);
        }
        String str2 = this.platform;
        if (str2 != null && !str2.isEmpty()) {
            arrayList.add("--target-platform");
            arrayList.add(this.platform);
        }
        String str3 = this.hashModulesPattern;
        if (str3 != null && !str3.isEmpty()) {
            arrayList.add("--hash-modules");
            arrayList.add(this.hashModulesPattern);
        }
        if (!this.resolveByDefault) {
            arrayList.add("--do-not-resolve-by-default");
        }
        for (ResolutionWarningSpec resolutionWarningSpec : this.moduleWarnings) {
            resolutionWarningSpec.validate();
            arrayList.add("--warn-if-resolved");
            arrayList.add(resolutionWarningSpec.getReason().toCommandLineOption());
        }
        arrayList.add(this.jmodFile.toString());
        return arrayList;
    }
}
