package org.apache.tools.ant.taskdefs.modules;

import androidx.exifinterface.media.ExifInterface;
import com.umeng.commonsdk.statistics.SdkVersion;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.PrintStream;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileVisitOption;
import java.nio.file.FileVisitResult;
import java.nio.file.Files;
import java.nio.file.SimpleFileVisitor;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Supplier;
import java.util.spi.ToolProvider;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import kotlin.UByte$$ExternalSyntheticBackport0;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.LogLevel;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.util.CompositeMapper;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.MergingMapper;
import org.apache.tools.ant.util.ResourceUtils;
import org.eclipse.jgit.transport.WalkEncryption;

/* JADX INFO: loaded from: classes2.dex */
public class Link extends Task {
    private static final String INVALID_LAUNCHER_STRING = "Launcher command must take the form name=module or name=module/mainclass";
    private boolean bindServices;
    private boolean checkDuplicateLegal;
    private Compression compression;
    private CompressionLevel compressionLevel;
    private Endianness endianness;
    private boolean ignoreSigning;
    private Path modulePath;
    private File outputDir;
    private LogLevel verboseLevel;
    private VMType vmType;
    private final List<ModuleSpec> modules = new ArrayList();
    private final List<ModuleSpec> observableModules = new ArrayList();
    private final List<Launcher> launchers = new ArrayList();
    private final List<LocaleSpec> locales = new ArrayList();
    private final List<PatternListEntry> ordering = new ArrayList();
    private final List<PatternListEntry> excludedFiles = new ArrayList();
    private final List<PatternListEntry> excludedResources = new ArrayList();
    private boolean includeHeaders = true;
    private boolean includeManPages = true;
    private boolean includeNativeCommands = true;
    private boolean debug = true;
    private final List<ReleaseInfo> releaseInfo = new ArrayList();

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

    public ModuleSpec createModule() {
        ModuleSpec moduleSpec = new ModuleSpec();
        this.modules.add(moduleSpec);
        return moduleSpec;
    }

    public void setModules(String str) {
        for (String str2 : str.split(",")) {
            this.modules.add(new ModuleSpec(str2));
        }
    }

    public ModuleSpec createObservableModule() {
        ModuleSpec moduleSpec = new ModuleSpec();
        this.observableModules.add(moduleSpec);
        return moduleSpec;
    }

    public void setObservableModules(String str) {
        for (String str2 : str.split(",")) {
            this.observableModules.add(new ModuleSpec(str2));
        }
    }

    public Launcher createLauncher() {
        Launcher launcher = new Launcher();
        this.launchers.add(launcher);
        return launcher;
    }

    public void setLaunchers(String str) {
        for (String str2 : str.split(",")) {
            this.launchers.add(new Launcher(str2));
        }
    }

    public LocaleSpec createLocale() {
        LocaleSpec localeSpec = new LocaleSpec();
        this.locales.add(localeSpec);
        return localeSpec;
    }

    public void setLocales(String str) {
        for (String str2 : str.split(",")) {
            this.locales.add(new LocaleSpec(str2));
        }
    }

    public PatternListEntry createExcludeFiles() {
        PatternListEntry patternListEntry = new PatternListEntry();
        this.excludedFiles.add(patternListEntry);
        return patternListEntry;
    }

    public void setExcludeFiles(String str) {
        for (String str2 : str.split(",")) {
            this.excludedFiles.add(new PatternListEntry(str2));
        }
    }

    public PatternListEntry createExcludeResources() {
        PatternListEntry patternListEntry = new PatternListEntry();
        this.excludedResources.add(patternListEntry);
        return patternListEntry;
    }

    public void setExcludeResources(String str) {
        for (String str2 : str.split(",")) {
            this.excludedResources.add(new PatternListEntry(str2));
        }
    }

    public PatternListEntry createResourceOrder() {
        PatternListEntry patternListEntry = new PatternListEntry();
        this.ordering.add(patternListEntry);
        return patternListEntry;
    }

    public void setResourceOrder(String str) {
        ArrayList arrayList = new ArrayList();
        for (String str2 : str.split(",")) {
            arrayList.add(new PatternListEntry(str2));
        }
        this.ordering.addAll(0, arrayList);
    }

    public boolean getBindServices() {
        return this.bindServices;
    }

    public void setBindServices(boolean z) {
        this.bindServices = z;
    }

    public boolean getIgnoreSigning() {
        return this.ignoreSigning;
    }

    public void setIgnoreSigning(boolean z) {
        this.ignoreSigning = z;
    }

    public boolean getIncludeHeaders() {
        return this.includeHeaders;
    }

    public void setIncludeHeaders(boolean z) {
        this.includeHeaders = z;
    }

    public boolean getIncludeManPages() {
        return this.includeManPages;
    }

    public void setIncludeManPages(boolean z) {
        this.includeManPages = z;
    }

    public boolean getIncludeNativeCommands() {
        return this.includeNativeCommands;
    }

    public void setIncludeNativeCommands(boolean z) {
        this.includeNativeCommands = z;
    }

    public boolean getDebug() {
        return this.debug;
    }

    public void setDebug(boolean z) {
        this.debug = z;
    }

    public LogLevel getVerboseLevel() {
        return this.verboseLevel;
    }

    public void setVerboseLevel(LogLevel logLevel) {
        this.verboseLevel = logLevel;
    }

    public File getDestDir() {
        return this.outputDir;
    }

    public void setDestDir(File file) {
        this.outputDir = file;
    }

    public CompressionLevel getCompress() {
        return this.compressionLevel;
    }

    public void setCompress(CompressionLevel compressionLevel) {
        this.compressionLevel = compressionLevel;
    }

    public Compression createCompress() {
        if (this.compression != null) {
            throw new BuildException("Only one nested compression element is permitted.", getLocation());
        }
        Compression compression = new Compression();
        this.compression = compression;
        return compression;
    }

    public Endianness getEndianness() {
        return this.endianness;
    }

    public void setEndianness(Endianness endianness) {
        this.endianness = endianness;
    }

    public boolean getCheckDuplicateLegal() {
        return this.checkDuplicateLegal;
    }

    public void setCheckDuplicateLegal(boolean z) {
        this.checkDuplicateLegal = z;
    }

    public VMType getVmType() {
        return this.vmType;
    }

    public void setVmType(VMType vMType) {
        this.vmType = vMType;
    }

    public ReleaseInfo createReleaseInfo() {
        ReleaseInfo releaseInfo = new ReleaseInfo();
        this.releaseInfo.add(releaseInfo);
        return releaseInfo;
    }

    public class ModuleSpec {
        private String name;

        public ModuleSpec() {
        }

        public ModuleSpec(String str) {
            setName(str);
        }

        public String getName() {
            return this.name;
        }

        public void setName(String str) {
            this.name = str;
        }

        public void validate() {
            if (this.name == null) {
                throw new BuildException("name is required for module.", Link.this.getLocation());
            }
        }
    }

    public class LocaleSpec {
        private String name;

        public LocaleSpec() {
        }

        public LocaleSpec(String str) {
            setName(str);
        }

        public String getName() {
            return this.name;
        }

        public void setName(String str) {
            this.name = str;
        }

        public void validate() {
            if (this.name == null) {
                throw new BuildException("name is required for locale.", Link.this.getLocation());
            }
        }
    }

    public class PatternListEntry {
        private File file;
        private String pattern;

        public PatternListEntry() {
        }

        public PatternListEntry(String str) {
            if (str.startsWith("@")) {
                setListFile(new File(str.substring(1)));
            } else {
                setPattern(str);
            }
        }

        public String getPattern() {
            return this.pattern;
        }

        public void setPattern(String str) {
            this.pattern = str;
        }

        public File getListFile() {
            return this.file;
        }

        public void setListFile(File file) {
            this.file = file;
        }

        public void validate() {
            String str = this.pattern;
            if ((str == null && this.file == null) || (str != null && this.file != null)) {
                throw new BuildException("Each entry in a pattern list must specify exactly one of pattern or file.", Link.this.getLocation());
            }
        }

        public String toOptionValue() {
            String str = this.pattern;
            return str != null ? str : "@" + this.file;
        }
    }

    public class Launcher {
        private String mainClass;
        private String module;
        private String name;

        public Launcher() {
        }

        public Launcher(String str) {
            Objects.requireNonNull(str, "Text cannot be null");
            int iLastIndexOf = str.lastIndexOf(61);
            if (iLastIndexOf < 1) {
                throw new BuildException(Link.INVALID_LAUNCHER_STRING);
            }
            setName(str.substring(0, iLastIndexOf));
            int iIndexOf = str.indexOf(47, iLastIndexOf);
            if (iIndexOf < 0) {
                setModule(str.substring(iLastIndexOf + 1));
                return;
            }
            int i = iLastIndexOf + 1;
            if (iIndexOf > i && iIndexOf < str.length() - 1) {
                setModule(str.substring(i, iIndexOf));
                setMainClass(str.substring(iIndexOf + 1));
                return;
            }
            throw new BuildException(Link.INVALID_LAUNCHER_STRING);
        }

        public String getName() {
            return this.name;
        }

        public void setName(String str) {
            this.name = str;
        }

        public String getModule() {
            return this.module;
        }

        public void setModule(String str) {
            this.module = str;
        }

        public String getMainClass() {
            return this.mainClass;
        }

        public void setMainClass(String str) {
            this.mainClass = str;
        }

        public void validate() {
            String str = this.name;
            if (str == null || str.isEmpty()) {
                throw new BuildException("Launcher must have a name", Link.this.getLocation());
            }
            String str2 = this.module;
            if (str2 == null || str2.isEmpty()) {
                throw new BuildException("Launcher must have specify a module", Link.this.getLocation());
            }
        }

        public String toString() {
            if (this.mainClass != null) {
                return this.name + "=" + this.module + "/" + this.mainClass;
            }
            return this.name + "=" + this.module;
        }
    }

    public static class Endianness extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"little", "big"};
        }
    }

    public static class VMType extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"client", "server", "minimal", "all"};
        }
    }

    public static class CompressionLevel extends EnumeratedAttribute {
        private static final Map<String, String> KEYWORDS;

        static {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            linkedHashMap.put(WalkEncryption.Vals.DEFAULT_VERS, WalkEncryption.Vals.DEFAULT_VERS);
            linkedHashMap.put(SdkVersion.MINI_VERSION, SdkVersion.MINI_VERSION);
            linkedHashMap.put(ExifInterface.GPS_MEASUREMENT_2D, ExifInterface.GPS_MEASUREMENT_2D);
            linkedHashMap.put("none", WalkEncryption.Vals.DEFAULT_VERS);
            linkedHashMap.put("strings", SdkVersion.MINI_VERSION);
            linkedHashMap.put("zip", ExifInterface.GPS_MEASUREMENT_2D);
            KEYWORDS = Collections.unmodifiableMap(linkedHashMap);
        }

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return (String[]) KEYWORDS.keySet().toArray(new String[0]);
        }

        String toCommandLineOption() {
            return KEYWORDS.get(getValue());
        }
    }

    public class Compression {
        private CompressionLevel level;
        private final List<PatternListEntry> patterns = new ArrayList();

        public Compression() {
        }

        public CompressionLevel getLevel() {
            return this.level;
        }

        public void setLevel(CompressionLevel compressionLevel) {
            this.level = compressionLevel;
        }

        public PatternListEntry createFiles() {
            PatternListEntry patternListEntry = Link.this.new PatternListEntry();
            this.patterns.add(patternListEntry);
            return patternListEntry;
        }

        public void setFiles(String str) {
            this.patterns.clear();
            for (String str2 : str.split(",")) {
                this.patterns.add(Link.this.new PatternListEntry(str2));
            }
        }

        public void validate() {
            if (this.level == null) {
                throw new BuildException("Compression level must be specified.", Link.this.getLocation());
            }
            this.patterns.forEach(new Link$$ExternalSyntheticLambda4());
        }

        public String toCommandLineOption() {
            StringBuilder sb = new StringBuilder(this.level.toCommandLineOption());
            if (!this.patterns.isEmpty()) {
                Iterator<PatternListEntry> it = this.patterns.iterator();
                String str = ":filter=";
                while (it.hasNext()) {
                    sb.append(str).append(it.next().toOptionValue());
                    str = ",";
                }
            }
            return sb.toString();
        }
    }

    public class ReleaseInfoKey {
        private String key;

        public ReleaseInfoKey() {
        }

        public ReleaseInfoKey(String str) {
            setKey(str);
        }

        public String getKey() {
            return this.key;
        }

        public void setKey(String str) {
            this.key = str;
        }

        public void validate() {
            if (this.key == null) {
                throw new BuildException("Release info key must define a 'key' attribute.", Link.this.getLocation());
            }
        }
    }

    public class ReleaseInfoEntry {
        private String charset = StandardCharsets.ISO_8859_1.name();
        private File file;
        private String key;
        private String value;

        public ReleaseInfoEntry() {
        }

        public ReleaseInfoEntry(String str, String str2) {
            setKey(str);
            setValue(str2);
        }

        public String getKey() {
            return this.key;
        }

        public void setKey(String str) {
            this.key = str;
        }

        public String getValue() {
            return this.value;
        }

        public void setValue(String str) {
            this.value = str;
        }

        public File getFile() {
            return this.file;
        }

        public void setFile(File file) {
            this.file = file;
        }

        public String getCharset() {
            return this.charset;
        }

        public void setCharset(String str) {
            this.charset = str;
        }

        public void validate() {
            File file = this.file;
            if (file == null && (this.key == null || this.value == null)) {
                throw new BuildException("Release info must define 'key' and 'value' attributes, or a 'file' attribute.", Link.this.getLocation());
            }
            if (file != null && (this.key != null || this.value != null)) {
                throw new BuildException("Release info cannot define both a file attribute and key/value attributes.", Link.this.getLocation());
            }
            String str = this.charset;
            if (str == null) {
                throw new BuildException("Charset cannot be null.", Link.this.getLocation());
            }
            try {
                Charset.forName(str);
            } catch (IllegalArgumentException e) {
                throw new BuildException(e, Link.this.getLocation());
            }
        }

        public Properties toProperties() {
            Properties properties = new Properties();
            File file = this.file;
            if (file != null) {
                try {
                    BufferedReader bufferedReaderNewBufferedReader = Files.newBufferedReader(file.toPath(), Charset.forName(this.charset));
                    try {
                        properties.load(bufferedReaderNewBufferedReader);
                        if (bufferedReaderNewBufferedReader != null) {
                            bufferedReaderNewBufferedReader.close();
                        }
                    } catch (Throwable th) {
                        if (bufferedReaderNewBufferedReader != null) {
                            try {
                                bufferedReaderNewBufferedReader.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                        }
                        throw th;
                    }
                } catch (IOException e) {
                    throw new BuildException("Cannot read release info file \"" + this.file + "\": " + e, e, Link.this.getLocation());
                }
            } else {
                properties.setProperty(this.key, this.value);
            }
            return properties;
        }
    }

    public class ReleaseInfo {
        private File file;
        private final List<ReleaseInfoEntry> propertiesToAdd = new ArrayList();
        private final List<ReleaseInfoKey> propertiesToDelete = new ArrayList();

        public ReleaseInfo() {
        }

        public File getFile() {
            return this.file;
        }

        public void setFile(File file) {
            this.file = file;
        }

        public ReleaseInfoEntry createAdd() {
            ReleaseInfoEntry releaseInfoEntry = Link.this.new ReleaseInfoEntry();
            this.propertiesToAdd.add(releaseInfoEntry);
            return releaseInfoEntry;
        }

        public ReleaseInfoKey createDelete() {
            ReleaseInfoKey releaseInfoKey = Link.this.new ReleaseInfoKey();
            this.propertiesToDelete.add(releaseInfoKey);
            return releaseInfoKey;
        }

        public void setDelete(String str) {
            for (String str2 : str.split(",")) {
                this.propertiesToDelete.add(Link.this.new ReleaseInfoKey(str2));
            }
        }

        public void validate() {
            this.propertiesToAdd.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.modules.Link$ReleaseInfo$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    ((Link.ReleaseInfoEntry) obj).validate();
                }
            });
            this.propertiesToDelete.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.modules.Link$ReleaseInfo$$ExternalSyntheticLambda1
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    ((Link.ReleaseInfoKey) obj).validate();
                }
            });
        }

        public Collection<String> toCommandLineOptions() {
            ArrayList arrayList = new ArrayList();
            if (this.file != null) {
                arrayList.add("--release-info=" + this.file);
            }
            if (!this.propertiesToAdd.isEmpty()) {
                StringBuilder sb = new StringBuilder("--release-info=add");
                Iterator<ReleaseInfoEntry> it = this.propertiesToAdd.iterator();
                while (it.hasNext()) {
                    Properties properties = it.next().toProperties();
                    for (String str : properties.stringPropertyNames()) {
                        sb.append(":").append(str).append("=");
                        sb.append(properties.getProperty(str));
                    }
                }
                arrayList.add(sb.toString());
            }
            if (!this.propertiesToDelete.isEmpty()) {
                StringBuilder sb2 = new StringBuilder("--release-info=del:keys=");
                Iterator<ReleaseInfoKey> it2 = this.propertiesToDelete.iterator();
                String str2 = "";
                while (it2.hasNext()) {
                    sb2.append(str2).append(it2.next().getKey());
                    str2 = ",";
                }
                arrayList.add(sb2.toString());
            }
            return arrayList;
        }
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if (this.outputDir == null) {
            throw new BuildException("Destination directory is required.", getLocation());
        }
        Path path = this.modulePath;
        if (path == null || path.isEmpty()) {
            throw new BuildException("Module path is required.", getLocation());
        }
        if (this.modules.isEmpty()) {
            throw new BuildException("At least one module must be specified.", getLocation());
        }
        if (this.outputDir.exists()) {
            final CompositeMapper compositeMapper = new CompositeMapper();
            try {
                Stream<java.nio.file.Path> streamWalk = Files.walk(this.outputDir.toPath(), new FileVisitOption[0]);
                try {
                    streamWalk.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda0
                        @Override // java.util.function.Consumer
                        public final void accept(Object obj) {
                            compositeMapper.add(new MergingMapper(((java.nio.file.Path) obj).toString()));
                        }
                    });
                    if (ResourceUtils.selectOutOfDateSources(this, this.modulePath, compositeMapper, getProject(), FileUtils.getFileUtils().getFileTimestampGranularity()).isEmpty()) {
                        log("Skipping image creation, since \"" + this.outputDir + "\" is already newer than all constituent modules.", 3);
                        if (streamWalk != null) {
                            streamWalk.close();
                            return;
                        }
                        return;
                    }
                    if (streamWalk != null) {
                        streamWalk.close();
                    }
                } catch (Throwable th) {
                    if (streamWalk != null) {
                        try {
                            streamWalk.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (IOException e) {
                throw new BuildException("Could not scan \"" + this.outputDir + "\" for being up-to-date: " + e, e, getLocation());
            }
            throw new BuildException("Could not scan \"" + this.outputDir + "\" for being up-to-date: " + e, e, getLocation());
        }
        this.modules.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda1
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ((Link.ModuleSpec) obj).validate();
            }
        });
        this.observableModules.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda1
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ((Link.ModuleSpec) obj).validate();
            }
        });
        this.launchers.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda2
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ((Link.Launcher) obj).validate();
            }
        });
        this.locales.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda3
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ((Link.LocaleSpec) obj).validate();
            }
        });
        this.ordering.forEach(new Link$$ExternalSyntheticLambda4());
        this.excludedFiles.forEach(new Link$$ExternalSyntheticLambda4());
        this.excludedResources.forEach(new Link$$ExternalSyntheticLambda4());
        Collection<String> collectionBuildJlinkArgs = buildJlinkArgs();
        ToolProvider toolProvider = (ToolProvider) ToolProvider.findFirst("jlink").orElseThrow(new Supplier() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda5
            @Override // java.util.function.Supplier
            public final Object get() {
                return this.f$0.m2093lambda$execute$1$orgapachetoolsanttaskdefsmodulesLink();
            }
        });
        if (this.outputDir.exists()) {
            log("Deleting existing " + this.outputDir, 3);
            deleteTree(this.outputDir.toPath());
        }
        log("Executing: jlink " + UByte$$ExternalSyntheticBackport0.m(StringUtils.SPACE, collectionBuildJlinkArgs), 3);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
        PrintStream printStream = new PrintStream(byteArrayOutputStream);
        try {
            PrintStream printStream2 = new PrintStream(byteArrayOutputStream2);
            try {
                int iRun = toolProvider.run(printStream, printStream2, (String[]) collectionBuildJlinkArgs.toArray(new String[0]));
                printStream2.close();
                printStream.close();
                if (iRun != 0) {
                    StringBuilder sb = new StringBuilder("jlink failed (exit code ");
                    sb.append(iRun).append(")");
                    if (byteArrayOutputStream.size() > 0) {
                        sb.append(", output is: ").append(byteArrayOutputStream);
                    }
                    if (byteArrayOutputStream2.size() > 0) {
                        sb.append(", error output is: ").append(byteArrayOutputStream2);
                    }
                    throw new BuildException(sb.toString(), getLocation());
                }
                LogLevel logLevel = this.verboseLevel;
                if (logLevel != null) {
                    int level = logLevel.getLevel();
                    if (byteArrayOutputStream.size() > 0) {
                        log(byteArrayOutputStream.toString(), level);
                    }
                    if (byteArrayOutputStream2.size() > 0) {
                        log(byteArrayOutputStream2.toString(), level);
                    }
                }
                log("Created " + this.outputDir.getAbsolutePath(), 2);
            } catch (Throwable th3) {
                try {
                    printStream2.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
                throw th3;
            }
        } catch (Throwable th5) {
            try {
                printStream.close();
            } catch (Throwable th6) {
                th5.addSuppressed(th6);
            }
            throw th5;
        }
    }

    /* JADX INFO: renamed from: lambda$execute$1$org-apache-tools-ant-taskdefs-modules-Link, reason: not valid java name */
    /* synthetic */ BuildException m2093lambda$execute$1$orgapachetoolsanttaskdefsmodulesLink() {
        return new BuildException("jlink tool not found in JDK.", getLocation());
    }

    private void deleteTree(java.nio.file.Path path) {
        try {
            Files.walkFileTree(path, new SimpleFileVisitor<java.nio.file.Path>() { // from class: org.apache.tools.ant.taskdefs.modules.Link.1
                @Override // java.nio.file.SimpleFileVisitor, java.nio.file.FileVisitor
                public FileVisitResult visitFile(java.nio.file.Path path2, BasicFileAttributes basicFileAttributes) throws IOException {
                    Files.delete(path2);
                    return FileVisitResult.CONTINUE;
                }

                @Override // java.nio.file.SimpleFileVisitor, java.nio.file.FileVisitor
                public FileVisitResult postVisitDirectory(java.nio.file.Path path2, IOException iOException) throws IOException {
                    if (iOException == null) {
                        Files.delete(path2);
                    }
                    return super.postVisitDirectory(path2, iOException);
                }
            });
        } catch (IOException e) {
            throw new BuildException("Could not delete \"" + path + "\": " + e, e, getLocation());
        }
    }

    private Collection<String> buildJlinkArgs() {
        ArrayList arrayList = new ArrayList();
        arrayList.add("--output");
        arrayList.add(this.outputDir.toString());
        arrayList.add("--module-path");
        arrayList.add(this.modulePath.toString());
        arrayList.add("--add-modules");
        arrayList.add((String) this.modules.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda6
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Link.ModuleSpec) obj).getName();
            }
        }).collect(Collectors.joining(",")));
        if (!this.observableModules.isEmpty()) {
            arrayList.add("--limit-modules");
            arrayList.add((String) this.observableModules.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda6
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((Link.ModuleSpec) obj).getName();
                }
            }).collect(Collectors.joining(",")));
        }
        if (!this.locales.isEmpty()) {
            arrayList.add("--include-locales=" + ((String) this.locales.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda7
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((Link.LocaleSpec) obj).getName();
                }
            }).collect(Collectors.joining(","))));
        }
        for (Launcher launcher : this.launchers) {
            arrayList.add("--launcher");
            arrayList.add(launcher.toString());
        }
        if (!this.ordering.isEmpty()) {
            arrayList.add("--order-resources=" + ((String) this.ordering.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda8
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((Link.PatternListEntry) obj).toOptionValue();
                }
            }).collect(Collectors.joining(","))));
        }
        if (!this.excludedFiles.isEmpty()) {
            arrayList.add("--exclude-files=" + ((String) this.excludedFiles.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda8
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((Link.PatternListEntry) obj).toOptionValue();
                }
            }).collect(Collectors.joining(","))));
        }
        if (!this.excludedResources.isEmpty()) {
            arrayList.add("--exclude-resources=" + ((String) this.excludedResources.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda8
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((Link.PatternListEntry) obj).toOptionValue();
                }
            }).collect(Collectors.joining(","))));
        }
        if (this.bindServices) {
            arrayList.add("--bind-services");
        }
        if (this.ignoreSigning) {
            arrayList.add("--ignore-signing-information");
        }
        if (!this.includeHeaders) {
            arrayList.add("--no-header-files");
        }
        if (!this.includeManPages) {
            arrayList.add("--no-man-pages");
        }
        if (!this.includeNativeCommands) {
            arrayList.add("--strip-native-commands");
        }
        if (!this.debug) {
            arrayList.add("--strip-debug");
        }
        if (this.verboseLevel != null) {
            arrayList.add("--verbose");
        }
        if (this.endianness != null) {
            arrayList.add("--endian");
            arrayList.add(this.endianness.getValue());
        }
        if (this.compressionLevel != null) {
            if (this.compression != null) {
                throw new BuildException("compressionLevel attribute and <compression> child element cannot both be present.", getLocation());
            }
            arrayList.add("--compress=" + this.compressionLevel.toCommandLineOption());
        }
        Compression compression = this.compression;
        if (compression != null) {
            compression.validate();
            arrayList.add("--compress=" + this.compression.toCommandLineOption());
        }
        if (this.vmType != null) {
            arrayList.add("--vm=" + this.vmType.getValue());
        }
        if (this.checkDuplicateLegal) {
            arrayList.add("--dedup-legal-notices=error-if-not-same-content");
        }
        for (ReleaseInfo releaseInfo : this.releaseInfo) {
            releaseInfo.validate();
            arrayList.addAll(releaseInfo.toCommandLineOptions());
        }
        return arrayList;
    }
}
