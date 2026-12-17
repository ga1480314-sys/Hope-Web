package org.apache.tools.ant.taskdefs;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.io.Reader;
import java.io.UnsupportedEncodingException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;
import java.util.Set;
import java.util.StringTokenizer;
import java.util.TreeMap;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Predicate;
import java.util.function.ToIntFunction;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;
import org.apache.tools.ant.types.ArchiveFileSet;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.Mapper;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.ZipFileSet;
import org.apache.tools.ant.types.spi.Service;
import org.apache.tools.ant.util.FileNameMapper;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.StreamUtils;
import org.apache.tools.zip.JarMarker;
import org.apache.tools.zip.ZipExtraField;
import org.apache.tools.zip.ZipOutputStream;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class Jar extends Zip {
    private static final String INDEX_NAME = "META-INF/INDEX.LIST";
    private static final ZipExtraField[] JAR_MARKER = {JarMarker.getInstance()};
    private static final String MANIFEST_NAME = "META-INF/MANIFEST.MF";
    private Manifest configuredManifest;
    private Manifest filesetManifest;
    private FilesetManifestConfig filesetManifestConfig;
    private Path indexJars;
    private Manifest manifest;
    private String manifestEncoding;
    private File manifestFile;
    private Manifest originalManifest;
    private List<String> rootEntries;
    private Manifest savedConfiguredManifest;
    private List<Service> serviceList = new ArrayList();
    private boolean mergeManifestsMain = true;
    private boolean index = false;
    private boolean indexMetaInf = false;
    private boolean createEmpty = false;
    private FileNameMapper indexJarsMapper = null;
    private StrictMode strict = new StrictMode("ignore");
    private boolean mergeClassPaths = false;
    private boolean flattenClassPaths = false;

    public Jar() {
        this.archiveType = "jar";
        this.emptyBehavior = "create";
        setEncoding("UTF8");
        setZip64Mode(Zip.Zip64ModeAttribute.NEVER);
        this.rootEntries = new Vector();
    }

    @Override // org.apache.tools.ant.taskdefs.Zip
    public void setWhenempty(Zip.WhenEmpty whenEmpty) {
        log("JARs are never empty, they contain at least a manifest file", 1);
    }

    public void setWhenmanifestonly(Zip.WhenEmpty whenEmpty) {
        this.emptyBehavior = whenEmpty.getValue();
    }

    public void setStrict(StrictMode strictMode) {
        this.strict = strictMode;
    }

    @Deprecated
    public void setJarfile(File file) {
        setDestFile(file);
    }

    public void setIndex(boolean z) {
        this.index = z;
    }

    public void setIndexMetaInf(boolean z) {
        this.indexMetaInf = z;
    }

    public void setManifestEncoding(String str) {
        this.manifestEncoding = str;
    }

    public void addConfiguredManifest(Manifest manifest) throws ManifestException {
        Manifest manifest2 = this.configuredManifest;
        if (manifest2 == null) {
            this.configuredManifest = manifest;
        } else {
            manifest2.merge(manifest, false, this.mergeClassPaths);
        }
        this.savedConfiguredManifest = this.configuredManifest;
    }

    public void setManifest(File file) {
        if (!file.exists()) {
            throw new BuildException("Manifest file: " + file + DirectoryScanner.DOES_NOT_EXIST_POSTFIX, getLocation());
        }
        this.manifestFile = file;
    }

    private Manifest getManifest(File file) {
        try {
            InputStreamReader inputStreamReader = new InputStreamReader(Files.newInputStream(file.toPath(), new OpenOption[0]), getManifestCharset());
            try {
                Manifest manifest = getManifest(inputStreamReader);
                inputStreamReader.close();
                return manifest;
            } catch (Throwable th) {
                try {
                    inputStreamReader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException("Unable to read manifest file: " + file + " (" + e.getMessage() + ")", e);
        }
    }

    private Manifest getManifestFromJar(File file) throws IOException {
        ZipFile zipFile = new ZipFile(file);
        try {
            ZipEntry zipEntry = (ZipEntry) StreamUtils.enumerationAsStream(zipFile.entries()).filter(new Predicate() { // from class: org.apache.tools.ant.taskdefs.Jar$$ExternalSyntheticLambda3
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return "META-INF/MANIFEST.MF".equalsIgnoreCase(((ZipEntry) obj).getName());
                }
            }).findFirst().orElse(null);
            if (zipEntry != null) {
                InputStreamReader inputStreamReader = new InputStreamReader(zipFile.getInputStream(zipEntry), StandardCharsets.UTF_8);
                try {
                    Manifest manifest = getManifest(inputStreamReader);
                    inputStreamReader.close();
                    zipFile.close();
                    return manifest;
                } catch (Throwable th) {
                    try {
                        inputStreamReader.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            }
            zipFile.close();
            return null;
        } catch (Throwable th3) {
            try {
                zipFile.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }

    private Manifest getManifest(Reader reader) {
        try {
            return new Manifest(reader);
        } catch (IOException e) {
            throw new BuildException("Unable to read manifest file (" + e.getMessage() + ")", e);
        } catch (ManifestException e2) {
            log("Manifest is invalid: " + e2.getMessage(), 0);
            throw new BuildException("Invalid Manifest: " + this.manifestFile, e2, getLocation());
        }
    }

    private boolean jarHasIndex(File file) throws IOException {
        ZipFile zipFile = new ZipFile(file);
        try {
            boolean zAnyMatch = StreamUtils.enumerationAsStream(zipFile.entries()).anyMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.Jar$$ExternalSyntheticLambda0
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return Jar.INDEX_NAME.equalsIgnoreCase(((ZipEntry) obj).getName());
                }
            });
            zipFile.close();
            return zAnyMatch;
        } catch (Throwable th) {
            try {
                zipFile.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public void setFilesetmanifest(FilesetManifestConfig filesetManifestConfig) {
        this.filesetManifestConfig = filesetManifestConfig;
        this.mergeManifestsMain = filesetManifestConfig != null && "merge".equals(filesetManifestConfig.getValue());
        FilesetManifestConfig filesetManifestConfig2 = this.filesetManifestConfig;
        if (filesetManifestConfig2 == null || MSVSSConstants.WRITABLE_SKIP.equals(filesetManifestConfig2.getValue())) {
            return;
        }
        this.doubleFilePass = true;
    }

    public void addMetainf(ZipFileSet zipFileSet) {
        zipFileSet.setPrefix("META-INF/");
        super.addFileset(zipFileSet);
    }

    public void addConfiguredIndexJars(Path path) {
        if (this.indexJars == null) {
            this.indexJars = new Path(getProject());
        }
        this.indexJars.append(path);
    }

    public void addConfiguredIndexJarsMapper(Mapper mapper) {
        if (this.indexJarsMapper != null) {
            throw new BuildException("Cannot define more than one indexjar-mapper", getLocation());
        }
        this.indexJarsMapper = mapper.getImplementation();
    }

    public FileNameMapper getIndexJarsMapper() {
        return this.indexJarsMapper;
    }

    public void addConfiguredService(Service service) {
        service.check();
        this.serviceList.add(service);
    }

    private void writeServices(ZipOutputStream zipOutputStream) throws IOException {
        for (Service service : this.serviceList) {
            InputStream asStream = service.getAsStream();
            try {
                super.zipFile(asStream, zipOutputStream, "META-INF/services/" + service.getType(), System.currentTimeMillis(), null, 33188);
                if (asStream != null) {
                    asStream.close();
                }
            } catch (Throwable th) {
                if (asStream != null) {
                    try {
                        asStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }
    }

    public void setMergeClassPathAttributes(boolean z) {
        this.mergeClassPaths = z;
    }

    public void setFlattenAttributes(boolean z) {
        this.flattenClassPaths = z;
    }

    @Override // org.apache.tools.ant.taskdefs.Zip
    protected void initZipOutputStream(ZipOutputStream zipOutputStream) throws IOException, BuildException {
        if (this.skipWriting) {
            return;
        }
        writeManifest(zipOutputStream, createManifest());
        writeServices(zipOutputStream);
    }

    private Manifest createManifest() throws BuildException {
        Manifest defaultManifest;
        File file;
        try {
            if (this.manifest == null && (file = this.manifestFile) != null) {
                this.manifest = getManifest(file);
            }
            boolean z = true;
            boolean z2 = !this.mergeManifestsMain && this.filesetManifest != null && this.configuredManifest == null && this.manifest == null;
            if (z2) {
                defaultManifest = new Manifest();
                defaultManifest.merge(this.filesetManifest, false, this.mergeClassPaths);
                defaultManifest.merge(Manifest.getDefaultManifest(), true, this.mergeClassPaths);
            } else {
                defaultManifest = Manifest.getDefaultManifest();
            }
            if (isInUpdateMode()) {
                defaultManifest.merge(this.originalManifest, false, this.mergeClassPaths);
            }
            if (!z2) {
                defaultManifest.merge(this.filesetManifest, false, this.mergeClassPaths);
            }
            defaultManifest.merge(this.configuredManifest, !this.mergeManifestsMain, this.mergeClassPaths);
            Manifest manifest = this.manifest;
            if (this.mergeManifestsMain) {
                z = false;
            }
            defaultManifest.merge(manifest, z, this.mergeClassPaths);
            return defaultManifest;
        } catch (ManifestException e) {
            log("Manifest is invalid: " + e.getMessage(), 0);
            throw new BuildException("Invalid Manifest", e, getLocation());
        }
    }

    private void writeManifest(ZipOutputStream zipOutputStream, Manifest manifest) throws IOException {
        StreamUtils.enumerationAsStream(manifest.getWarnings()).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Jar$$ExternalSyntheticLambda2
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2070lambda$writeManifest$2$orgapachetoolsanttaskdefsJar((String) obj);
            }
        });
        zipDir((Resource) null, zipOutputStream, "META-INF/", 16877, JAR_MARKER);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        PrintWriter printWriter = new PrintWriter(new OutputStreamWriter(byteArrayOutputStream, Manifest.JAR_CHARSET));
        manifest.write(printWriter, this.flattenClassPaths);
        if (printWriter.checkError()) {
            throw new IOException("Encountered an error writing the manifest");
        }
        printWriter.close();
        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(byteArrayOutputStream.toByteArray());
        try {
            super.zipFile(byteArrayInputStream, zipOutputStream, "META-INF/MANIFEST.MF", System.currentTimeMillis(), null, 33188);
            FileUtils.close((InputStream) byteArrayInputStream);
            super.initZipOutputStream(zipOutputStream);
        } catch (Throwable th) {
            FileUtils.close((InputStream) byteArrayInputStream);
            throw th;
        }
    }

    /* JADX INFO: renamed from: lambda$writeManifest$2$org-apache-tools-ant-taskdefs-Jar, reason: not valid java name */
    /* synthetic */ void m2070lambda$writeManifest$2$orgapachetoolsanttaskdefsJar(String str) {
        log("Manifest warning: " + str, 1);
    }

    @Override // org.apache.tools.ant.taskdefs.Zip
    protected void finalizeZipOutputStream(ZipOutputStream zipOutputStream) throws IOException, BuildException {
        if (this.index) {
            createIndexList(zipOutputStream);
        }
    }

    private void createIndexList(ZipOutputStream zipOutputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        PrintWriter printWriter = new PrintWriter(new OutputStreamWriter(byteArrayOutputStream, StandardCharsets.UTF_8));
        printWriter.println("JarIndex-Version: 1.0");
        printWriter.println();
        printWriter.println(this.zipFile.getName());
        writeIndexLikeList(new ArrayList<>(this.addedDirs.keySet()), this.rootEntries, printWriter);
        printWriter.println();
        if (this.indexJars != null) {
            FileNameMapper fileNameMapperCreateDefaultIndexJarsMapper = this.indexJarsMapper;
            if (fileNameMapperCreateDefaultIndexJarsMapper == null) {
                fileNameMapperCreateDefaultIndexJarsMapper = createDefaultIndexJarsMapper();
            }
            for (String str : this.indexJars.list()) {
                String[] strArrMapFileName = fileNameMapperCreateDefaultIndexJarsMapper.mapFileName(str);
                if (strArrMapFileName != null && strArrMapFileName.length > 0) {
                    ArrayList arrayList = new ArrayList();
                    ArrayList arrayList2 = new ArrayList();
                    grabFilesAndDirs(str, arrayList, arrayList2);
                    if (arrayList.size() + arrayList2.size() > 0) {
                        printWriter.println(strArrMapFileName[0]);
                        writeIndexLikeList(arrayList, arrayList2, printWriter);
                        printWriter.println();
                    }
                }
            }
        }
        if (printWriter.checkError()) {
            throw new IOException("Encountered an error writing jar index");
        }
        printWriter.close();
        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(byteArrayOutputStream.toByteArray());
        try {
            super.zipFile(byteArrayInputStream, zipOutputStream, INDEX_NAME, System.currentTimeMillis(), null, 33188);
            byteArrayInputStream.close();
        } catch (Throwable th) {
            try {
                byteArrayInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private FileNameMapper createDefaultIndexJarsMapper() {
        String[] strArr;
        Manifest.Attribute attribute = createManifest().getMainSection().getAttribute(Manifest.ATTRIBUTE_CLASSPATH);
        if (attribute == null || attribute.getValue() == null) {
            strArr = null;
        } else {
            StringTokenizer stringTokenizer = new StringTokenizer(attribute.getValue(), StringUtils.SPACE);
            strArr = new String[stringTokenizer.countTokens()];
            int i = 0;
            while (stringTokenizer.hasMoreTokens()) {
                strArr[i] = stringTokenizer.nextToken();
                i++;
            }
        }
        return new IndexJarsFilenameMapper(strArr);
    }

    @Override // org.apache.tools.ant.taskdefs.Zip
    protected void zipFile(InputStream inputStream, ZipOutputStream zipOutputStream, String str, long j, File file, int i) throws IOException {
        if ("META-INF/MANIFEST.MF".equalsIgnoreCase(str)) {
            if (isFirstPass()) {
                filesetManifest(file, inputStream);
            }
        } else {
            if (INDEX_NAME.equalsIgnoreCase(str) && this.index) {
                logWhenWriting("Warning: selected " + this.archiveType + " files include a META-INF/INDEX.LIST which will be replaced by a newly generated one.", 1);
                return;
            }
            if (this.index && !str.contains("/")) {
                this.rootEntries.add(str);
            }
            super.zipFile(inputStream, zipOutputStream, str, j, file, i);
        }
    }

    private void filesetManifest(File file, InputStream inputStream) throws IOException {
        Manifest manifest;
        File file2 = this.manifestFile;
        if (file2 != null && file2.equals(file)) {
            log("Found manifest " + file, 3);
            if (inputStream == null) {
                this.manifest = getManifest(file);
                return;
            }
            InputStreamReader inputStreamReader = new InputStreamReader(inputStream, getManifestCharset());
            try {
                this.manifest = getManifest(inputStreamReader);
                inputStreamReader.close();
                return;
            } catch (Throwable th) {
                try {
                    inputStreamReader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        FilesetManifestConfig filesetManifestConfig = this.filesetManifestConfig;
        if (filesetManifestConfig == null || MSVSSConstants.WRITABLE_SKIP.equals(filesetManifestConfig.getValue())) {
            return;
        }
        logWhenWriting("Found manifest to merge in file " + file, 3);
        try {
            if (inputStream == null) {
                manifest = getManifest(file);
            } else {
                InputStreamReader inputStreamReader2 = new InputStreamReader(inputStream, getManifestCharset());
                try {
                    manifest = getManifest(inputStreamReader2);
                    inputStreamReader2.close();
                } catch (Throwable th3) {
                    try {
                        inputStreamReader2.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                    throw th3;
                }
            }
            Manifest manifest2 = this.filesetManifest;
            if (manifest2 == null) {
                this.filesetManifest = manifest;
            } else {
                manifest2.merge(manifest, false, this.mergeClassPaths);
            }
        } catch (UnsupportedEncodingException e) {
            throw new BuildException("Unsupported encoding while reading manifest: " + e.getMessage(), e);
        } catch (ManifestException e2) {
            log("Manifest in file " + file + " is invalid: " + e2.getMessage(), 0);
            throw new BuildException("Invalid Manifest", e2, getLocation());
        }
    }

    @Override // org.apache.tools.ant.taskdefs.Zip
    protected Zip.ArchiveState getResourcesToAdd(ResourceCollection[] resourceCollectionArr, File file, boolean z) throws BuildException {
        boolean zJarHasIndex = true;
        if (this.skipWriting) {
            Resource[][] resourceArrGrabManifests = grabManifests(resourceCollectionArr);
            int length = 0;
            for (Resource[] resourceArr : resourceArrGrabManifests) {
                length += resourceArr.length;
            }
            log("found a total of " + length + " manifests in " + resourceArrGrabManifests.length + " resource collections", 3);
            return new Zip.ArchiveState(true, resourceArrGrabManifests);
        }
        if (file.exists()) {
            try {
                Manifest manifestFromJar = getManifestFromJar(file);
                this.originalManifest = manifestFromJar;
                if (manifestFromJar == null) {
                    log("Updating jar since the current jar has no manifest", 3);
                } else if (!createManifest().equals(this.originalManifest)) {
                    log("Updating jar since jar manifest has changed", 3);
                }
            } catch (Throwable th) {
                log("error while reading original manifest in file: " + file.toString() + " due to " + th.getMessage(), 1);
            }
            z = true;
        } else {
            z = true;
        }
        this.createEmpty = z;
        if (z || !this.index) {
            zJarHasIndex = z;
        } else {
            try {
                zJarHasIndex = true ^ jarHasIndex(file);
            } catch (IOException unused) {
            }
        }
        return super.getResourcesToAdd(resourceCollectionArr, file, zJarHasIndex);
    }

    @Override // org.apache.tools.ant.taskdefs.Zip
    protected boolean createEmptyZip(File file) throws BuildException {
        if (!this.createEmpty) {
            return true;
        }
        if (MSVSSConstants.WRITABLE_SKIP.equals(this.emptyBehavior)) {
            if (!this.skipWriting) {
                log("Warning: skipping " + this.archiveType + " archive " + file + " because no files were included.", 1);
            }
            return true;
        }
        if ("fail".equals(this.emptyBehavior)) {
            throw new BuildException("Cannot create " + this.archiveType + " archive " + file + ": no files were included.", getLocation());
        }
        if (!this.skipWriting) {
            log("Building MANIFEST-only jar: " + getDestFile().getAbsolutePath());
            try {
                try {
                    ZipOutputStream zipOutputStream = new ZipOutputStream(getDestFile());
                    try {
                        zipOutputStream.setEncoding(getEncoding());
                        zipOutputStream.setUseZip64(getZip64Mode().getMode());
                        if (isCompress()) {
                            zipOutputStream.setMethod(8);
                        } else {
                            zipOutputStream.setMethod(0);
                        }
                        initZipOutputStream(zipOutputStream);
                        finalizeZipOutputStream(zipOutputStream);
                        zipOutputStream.close();
                        this.createEmpty = false;
                    } catch (Throwable th) {
                        try {
                            zipOutputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (IOException e) {
                    throw new BuildException("Could not create almost empty JAR archive (" + e.getMessage() + ")", e, getLocation());
                }
            } catch (Throwable th3) {
                this.createEmpty = false;
                throw th3;
            }
        }
        return true;
    }

    @Override // org.apache.tools.ant.taskdefs.Zip
    protected void cleanUp() {
        super.cleanUp();
        checkJarSpec();
        if (!this.doubleFilePass || !this.skipWriting) {
            this.manifest = null;
            this.configuredManifest = this.savedConfiguredManifest;
            this.filesetManifest = null;
            this.originalManifest = null;
        }
        this.rootEntries.clear();
    }

    private void checkJarSpec() {
        StringBuilder sb = new StringBuilder();
        Manifest manifest = this.configuredManifest;
        Manifest.Section mainSection = manifest == null ? null : manifest.getMainSection();
        if (mainSection == null) {
            sb.append("No Implementation-Title set.No Implementation-Version set.No Implementation-Vendor set.");
        } else {
            if (mainSection.getAttribute("Implementation-Title") == null) {
                sb.append("No Implementation-Title set.");
            }
            if (mainSection.getAttribute("Implementation-Version") == null) {
                sb.append("No Implementation-Version set.");
            }
            if (mainSection.getAttribute("Implementation-Vendor") == null) {
                sb.append("No Implementation-Vendor set.");
            }
        }
        if (sb.length() > 0) {
            sb.append(String.format("%nLocation: %s%n", getLocation()));
            if ("fail".equalsIgnoreCase(this.strict.getValue())) {
                throw new BuildException(sb.toString(), getLocation());
            }
            logWhenWriting(sb.toString(), this.strict.getLogLevel());
        }
    }

    @Override // org.apache.tools.ant.taskdefs.Zip
    public void reset() {
        super.reset();
        this.emptyBehavior = "create";
        this.configuredManifest = null;
        this.filesetManifestConfig = null;
        this.mergeManifestsMain = false;
        this.manifestFile = null;
        this.index = false;
    }

    public static class FilesetManifestConfig extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{MSVSSConstants.WRITABLE_SKIP, "merge", "mergewithoutmain"};
        }
    }

    protected final void writeIndexLikeList(List<String> list, List<String> list2, final PrintWriter printWriter) {
        Collections.sort(list);
        Collections.sort(list2);
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            String strReplace = it.next().replace('\\', FastIgnoreRule.PATH_SEPARATOR);
            if (strReplace.startsWith("./")) {
                strReplace = strReplace.substring(2);
            }
            while (strReplace.startsWith("/")) {
                strReplace = strReplace.substring(1);
            }
            int iLastIndexOf = strReplace.lastIndexOf(47);
            if (iLastIndexOf != -1) {
                strReplace = strReplace.substring(0, iLastIndexOf);
            }
            if (this.indexMetaInf || !strReplace.startsWith("META-INF")) {
                printWriter.println(strReplace);
            }
        }
        Objects.requireNonNull(printWriter);
        list2.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Jar$$ExternalSyntheticLambda5
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                printWriter.println((String) obj);
            }
        });
    }

    protected static String findJarName(String str, String[] strArr) {
        if (strArr == null) {
            return new File(str).getName();
        }
        String strReplace = str.replace(File.separatorChar, FastIgnoreRule.PATH_SEPARATOR);
        TreeMap treeMap = new TreeMap(Comparator.comparingInt(new ToIntFunction() { // from class: org.apache.tools.ant.taskdefs.Jar$$ExternalSyntheticLambda4
            @Override // java.util.function.ToIntFunction
            public final int applyAsInt(Object obj) {
                return Jar.lambda$findJarName$3((String) obj);
            }
        }).reversed());
        for (String str2 : strArr) {
            String strSubstring = str2;
            while (true) {
                if (strReplace.endsWith(strSubstring)) {
                    treeMap.put(strSubstring, str2);
                    break;
                }
                int iIndexOf = strSubstring.indexOf(47);
                if (iIndexOf < 0) {
                    break;
                }
                strSubstring = strSubstring.substring(iIndexOf + 1);
            }
        }
        if (treeMap.isEmpty()) {
            return null;
        }
        return (String) treeMap.get(treeMap.firstKey());
    }

    static /* synthetic */ int lambda$findJarName$3(String str) {
        if (str == null) {
            return 0;
        }
        return str.length();
    }

    protected static void grabFilesAndDirs(String str, List<String> list, final List<String> list2) throws IOException {
        org.apache.tools.zip.ZipFile zipFile = new org.apache.tools.zip.ZipFile(str, "utf-8");
        try {
            final HashSet hashSet = new HashSet();
            StreamUtils.enumerationAsStream(zipFile.getEntries()).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Jar$$ExternalSyntheticLambda1
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    Jar.lambda$grabFilesAndDirs$4(hashSet, list2, (org.apache.tools.zip.ZipEntry) obj);
                }
            });
            list.addAll(hashSet);
            zipFile.close();
        } catch (Throwable th) {
            try {
                zipFile.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static /* synthetic */ void lambda$grabFilesAndDirs$4(Set set, List list, org.apache.tools.zip.ZipEntry zipEntry) {
        String name = zipEntry.getName();
        if (zipEntry.isDirectory()) {
            set.add(name);
        } else if (!name.contains("/")) {
            list.add(name);
        } else {
            set.add(name.substring(0, name.lastIndexOf(47) + 1));
        }
    }

    private Resource[][] grabManifests(ResourceCollection[] resourceCollectionArr) {
        Resource[][] resourceArr = new Resource[resourceCollectionArr.length][];
        for (int i = 0; i < resourceCollectionArr.length; i++) {
            ResourceCollection resourceCollection = resourceCollectionArr[i];
            Resource[][] resourceArrGrabResources = resourceCollection instanceof FileSet ? grabResources(new FileSet[]{(FileSet) resourceCollection}) : grabNonFileSetResources(new ResourceCollection[]{resourceCollection});
            int i2 = 0;
            while (true) {
                Resource[] resourceArr2 = resourceArrGrabResources[0];
                if (i2 >= resourceArr2.length) {
                    break;
                }
                String strReplace = resourceArr2[i2].getName().replace('\\', FastIgnoreRule.PATH_SEPARATOR);
                ResourceCollection resourceCollection2 = resourceCollectionArr[i];
                if (resourceCollection2 instanceof ArchiveFileSet) {
                    ArchiveFileSet archiveFileSet = (ArchiveFileSet) resourceCollection2;
                    if (!archiveFileSet.getFullpath(getProject()).isEmpty()) {
                        strReplace = archiveFileSet.getFullpath(getProject());
                    } else if (!archiveFileSet.getPrefix(getProject()).isEmpty()) {
                        String prefix = archiveFileSet.getPrefix(getProject());
                        if (!prefix.endsWith("/") && !prefix.endsWith("\\")) {
                            prefix = prefix + "/";
                        }
                        strReplace = prefix + strReplace;
                    }
                }
                if ("META-INF/MANIFEST.MF".equalsIgnoreCase(strReplace)) {
                    resourceArr[i] = new Resource[]{resourceArrGrabResources[0][i2]};
                    break;
                }
                i2++;
            }
            if (resourceArr[i] == null) {
                resourceArr[i] = new Resource[0];
            }
        }
        return resourceArr;
    }

    private Charset getManifestCharset() {
        String str = this.manifestEncoding;
        if (str == null) {
            return Charset.defaultCharset();
        }
        try {
            return Charset.forName(str);
        } catch (IllegalArgumentException e) {
            throw new BuildException("Unsupported encoding while reading manifest: " + e.getMessage(), e);
        }
    }

    public static class StrictMode extends EnumeratedAttribute {
        public StrictMode() {
        }

        public StrictMode(String str) {
            setValue(str);
        }

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"fail", "warn", "ignore"};
        }

        public int getLogLevel() {
            return "ignore".equals(getValue()) ? 3 : 1;
        }
    }

    private static class IndexJarsFilenameMapper implements FileNameMapper {
        private String[] classpath;

        @Override // org.apache.tools.ant.util.FileNameMapper
        public void setFrom(String str) {
        }

        @Override // org.apache.tools.ant.util.FileNameMapper
        public void setTo(String str) {
        }

        IndexJarsFilenameMapper(String[] strArr) {
            this.classpath = strArr;
        }

        @Override // org.apache.tools.ant.util.FileNameMapper
        public String[] mapFileName(String str) {
            String strFindJarName = Jar.findJarName(str, this.classpath);
            if (strFindJarName == null) {
                return null;
            }
            return new String[]{strFindJarName};
        }
    }
}
