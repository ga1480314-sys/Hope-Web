package org.apache.tools.ant.taskdefs;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Stack;
import java.util.Vector;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.function.Predicate;
import java.util.function.Supplier;
import java.util.stream.Stream;
import java.util.zip.CRC32;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;
import org.apache.tools.ant.types.ArchiveFileSet;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.ZipFileSet;
import org.apache.tools.ant.types.ZipScanner;
import org.apache.tools.ant.types.resources.ArchiveResource;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.types.resources.Union;
import org.apache.tools.ant.types.resources.ZipResource;
import org.apache.tools.ant.types.resources.selectors.ResourceSelector;
import org.apache.tools.ant.util.DateUtils;
import org.apache.tools.ant.util.FileNameMapper;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.GlobPatternMapper;
import org.apache.tools.ant.util.IdentityMapper;
import org.apache.tools.ant.util.MergingMapper;
import org.apache.tools.ant.util.ResourceUtils;
import org.apache.tools.tar.TarConstants;
import org.apache.tools.zip.Zip64Mode;
import org.apache.tools.zip.ZipEntry;
import org.apache.tools.zip.ZipExtraField;
import org.apache.tools.zip.ZipFile;
import org.apache.tools.zip.ZipOutputStream;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes2.dex */
public class Zip extends MatchingTask {
    private static final int BUFFER_SIZE = 8192;
    private static final ThreadLocal<ZipExtraField[]> CURRENT_ZIP_EXTRA;
    private static final ThreadLocal<Boolean> HAVE_NON_FILE_SET_RESOURCES_TO_ADD;
    private static final int ROUNDUP_MILLIS = 1999;
    private static final int ZIP_FILE_TIMESTAMP_GRANULARITY = 2000;
    private File baseDir;
    private String encoding;
    protected File zipFile;
    private ZipScanner zs;
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private static final long EMPTY_CRC = new CRC32().getValue();
    private static final ResourceSelector MISSING_SELECTOR = new ResourceSelector() { // from class: org.apache.tools.ant.taskdefs.Zip$$ExternalSyntheticLambda6
        @Override // org.apache.tools.ant.types.resources.selectors.ResourceSelector
        public final boolean isSelected(Resource resource) {
            return Zip.lambda$static$0(resource);
        }
    };
    private static final ResourceUtils.ResourceSelectorProvider MISSING_DIR_PROVIDER = new ResourceUtils.ResourceSelectorProvider() { // from class: org.apache.tools.ant.taskdefs.Zip$$ExternalSyntheticLambda7
        @Override // org.apache.tools.ant.util.ResourceUtils.ResourceSelectorProvider
        public final ResourceSelector getTargetSelectorForSource(Resource resource) {
            return Zip.MISSING_SELECTOR;
        }
    };
    protected Hashtable<String, String> entries = new Hashtable<>();
    private final List<FileSet> groupfilesets = new Vector();
    private final List<ZipFileSet> filesetsFromGroupfilesets = new Vector();
    protected String duplicate = "add";
    private boolean doCompress = true;
    private boolean doUpdate = false;
    private boolean savedDoUpdate = false;
    private boolean doFilesonly = false;
    protected String archiveType = "zip";
    protected String emptyBehavior = MSVSSConstants.WRITABLE_SKIP;
    private final List<ResourceCollection> resources = new Vector();
    protected Hashtable<String, String> addedDirs = new Hashtable<>();
    private final List<String> addedFiles = new Vector();
    private String fixedModTime = null;
    private long modTimeMillis = 0;
    protected boolean doubleFilePass = false;
    protected boolean skipWriting = false;
    private boolean updatedFile = false;
    private boolean addingNewFiles = false;
    private boolean keepCompression = false;
    private boolean roundUp = true;
    private String comment = "";
    private int level = -1;
    private boolean preserve0Permissions = false;
    private boolean useLanguageEncodingFlag = true;
    private UnicodeExtraField createUnicodeExtraFields = UnicodeExtraField.NEVER;
    private boolean fallBackToUTF8 = false;
    private Zip64ModeAttribute zip64Mode = Zip64ModeAttribute.AS_NEEDED;

    protected void finalizeZipOutputStream(ZipOutputStream zipOutputStream) throws IOException, BuildException {
    }

    protected void initZipOutputStream(ZipOutputStream zipOutputStream) throws IOException, BuildException {
    }

    static {
        final Supplier supplier = new Supplier() { // from class: org.apache.tools.ant.taskdefs.Zip$$ExternalSyntheticLambda8
            @Override // java.util.function.Supplier
            public final Object get() {
                return Boolean.FALSE;
            }
        };
        HAVE_NON_FILE_SET_RESOURCES_TO_ADD = new ThreadLocal() { // from class: org.apache.tools.ant.taskdefs.Zip$$ExternalSyntheticThreadLocal10
            @Override // java.lang.ThreadLocal
            protected /* synthetic */ Object initialValue() {
                return supplier.get();
            }
        };
        CURRENT_ZIP_EXTRA = new ThreadLocal<>();
    }

    static /* synthetic */ boolean lambda$static$0(Resource resource) {
        return !resource.isExists();
    }

    protected final boolean isFirstPass() {
        return !this.doubleFilePass || this.skipWriting;
    }

    @Deprecated
    public void setZipfile(File file) {
        setDestFile(file);
    }

    @Deprecated
    public void setFile(File file) {
        setDestFile(file);
    }

    public void setDestFile(File file) {
        this.zipFile = file;
    }

    public File getDestFile() {
        return this.zipFile;
    }

    public void setBasedir(File file) {
        this.baseDir = file;
    }

    public void setCompress(boolean z) {
        this.doCompress = z;
    }

    public boolean isCompress() {
        return this.doCompress;
    }

    public void setFilesonly(boolean z) {
        this.doFilesonly = z;
    }

    public void setUpdate(boolean z) {
        this.doUpdate = z;
        this.savedDoUpdate = z;
    }

    public boolean isInUpdateMode() {
        return this.doUpdate;
    }

    public void addFileset(FileSet fileSet) {
        add(fileSet);
    }

    public void addZipfileset(ZipFileSet zipFileSet) {
        add(zipFileSet);
    }

    public void add(ResourceCollection resourceCollection) {
        this.resources.add(resourceCollection);
    }

    public void addZipGroupFileset(FileSet fileSet) {
        this.groupfilesets.add(fileSet);
    }

    public void setDuplicate(Duplicate duplicate) {
        this.duplicate = duplicate.getValue();
    }

    public static class WhenEmpty extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"fail", MSVSSConstants.WRITABLE_SKIP, "create"};
        }
    }

    public void setWhenempty(WhenEmpty whenEmpty) {
        this.emptyBehavior = whenEmpty.getValue();
    }

    public void setEncoding(String str) {
        this.encoding = str;
    }

    public String getEncoding() {
        return this.encoding;
    }

    public void setKeepCompression(boolean z) {
        this.keepCompression = z;
    }

    public void setComment(String str) {
        this.comment = str;
    }

    public String getComment() {
        return this.comment;
    }

    public void setLevel(int i) {
        this.level = i;
    }

    public int getLevel() {
        return this.level;
    }

    public void setRoundUp(boolean z) {
        this.roundUp = z;
    }

    public void setPreserve0Permissions(boolean z) {
        this.preserve0Permissions = z;
    }

    public boolean getPreserve0Permissions() {
        return this.preserve0Permissions;
    }

    public void setUseLanguageEncodingFlag(boolean z) {
        this.useLanguageEncodingFlag = z;
    }

    public boolean getUseLanguageEnodingFlag() {
        return this.useLanguageEncodingFlag;
    }

    public void setCreateUnicodeExtraFields(UnicodeExtraField unicodeExtraField) {
        this.createUnicodeExtraFields = unicodeExtraField;
    }

    public UnicodeExtraField getCreateUnicodeExtraFields() {
        return this.createUnicodeExtraFields;
    }

    public void setFallBackToUTF8(boolean z) {
        this.fallBackToUTF8 = z;
    }

    public boolean getFallBackToUTF8() {
        return this.fallBackToUTF8;
    }

    public void setZip64Mode(Zip64ModeAttribute zip64ModeAttribute) {
        this.zip64Mode = zip64ModeAttribute;
    }

    public Zip64ModeAttribute getZip64Mode() {
        return this.zip64Mode;
    }

    public void setModificationtime(String str) {
        this.fixedModTime = str;
    }

    public String getModificationtime() {
        return this.fixedModTime;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if (this.doubleFilePass) {
            this.skipWriting = true;
            executeMain();
            this.skipWriting = false;
        }
        executeMain();
    }

    protected boolean hasUpdatedFile() {
        return this.updatedFile;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public void executeMain() throws BuildException {
        checkAttributesAndElements();
        this.addingNewFiles = true;
        processDoUpdate();
        processGroupFilesets();
        ArrayList arrayList = new ArrayList();
        if (this.baseDir != null) {
            FileSet fileSet = (FileSet) getImplicitFileSet().clone();
            fileSet.setDir(this.baseDir);
            arrayList.add(fileSet);
        }
        arrayList.addAll(this.resources);
        ResourceCollection[] resourceCollectionArr = (ResourceCollection[]) arrayList.toArray(new ResourceCollection[0]);
        File file = null;
        zipOutputStream = null;
        ZipOutputStream zipOutputStream = null;
        try {
            try {
                ArchiveState resourcesToAdd = getResourcesToAdd(resourceCollectionArr, this.zipFile, false);
                if (!resourcesToAdd.isOutOfDate()) {
                    cleanUp();
                    return;
                }
                File parentFile = this.zipFile.getParentFile();
                if (parentFile != null && !parentFile.isDirectory() && !parentFile.mkdirs() && !parentFile.isDirectory()) {
                    throw new BuildException("Failed to create missing parent directory for %s", this.zipFile);
                }
                this.updatedFile = true;
                if (!this.zipFile.exists() && resourcesToAdd.isWithoutAnyResources()) {
                    createEmptyZip(this.zipFile);
                    cleanUp();
                    return;
                }
                Resource[][] resourcesToAdd2 = resourcesToAdd.getResourcesToAdd();
                File fileRenameFile = this.doUpdate ? renameFile() : null;
                try {
                    String str = this.doUpdate ? "Updating " : "Building ";
                    if (!this.skipWriting) {
                        log(str + this.archiveType + ": " + this.zipFile.getAbsolutePath());
                    }
                    try {
                        if (!this.skipWriting) {
                            ZipOutputStream zipOutputStream2 = new ZipOutputStream(this.zipFile);
                            try {
                                zipOutputStream2.setEncoding(this.encoding);
                                zipOutputStream2.setUseLanguageEncodingFlag(this.useLanguageEncodingFlag);
                                zipOutputStream2.setCreateUnicodeExtraFields(this.createUnicodeExtraFields.getPolicy());
                                zipOutputStream2.setFallbackToUTF8(this.fallBackToUTF8);
                                zipOutputStream2.setMethod(this.doCompress ? 8 : 0);
                                zipOutputStream2.setLevel(this.level);
                                zipOutputStream2.setUseZip64(this.zip64Mode.getMode());
                                zipOutputStream = zipOutputStream2;
                            } catch (Throwable th) {
                                th = th;
                                zipOutputStream = zipOutputStream2;
                                closeZout(zipOutputStream, false);
                                throw th;
                            }
                        }
                        initZipOutputStream(zipOutputStream);
                        for (int i = 0; i < resourceCollectionArr.length; i++) {
                            Resource[] resourceArr = resourcesToAdd2[i];
                            if (resourceArr.length != 0) {
                                addResources(resourceCollectionArr[i], resourceArr, zipOutputStream);
                            }
                        }
                        if (this.doUpdate) {
                            this.addingNewFiles = false;
                            ZipFileSet zipFileSet = new ZipFileSet();
                            zipFileSet.setProject(getProject());
                            zipFileSet.setSrc(fileRenameFile);
                            zipFileSet.setDefaultexcludes(false);
                            Iterator<String> it = this.addedFiles.iterator();
                            while (it.hasNext()) {
                                zipFileSet.createExclude().setName(it.next());
                            }
                            final DirectoryScanner directoryScanner = zipFileSet.getDirectoryScanner(getProject());
                            ((ZipScanner) directoryScanner).setEncoding(this.encoding);
                            Stream streamOf = Stream.of((Object[]) directoryScanner.getIncludedFiles());
                            if (!this.doFilesonly) {
                                streamOf = Stream.concat(streamOf, Stream.of((Object[]) directoryScanner.getIncludedDirectories()));
                            }
                            Objects.requireNonNull(directoryScanner);
                            addResources((FileSet) zipFileSet, (Resource[]) streamOf.map(new Function() { // from class: org.apache.tools.ant.taskdefs.Zip$$ExternalSyntheticLambda4
                                @Override // java.util.function.Function
                                public final Object apply(Object obj) {
                                    return directoryScanner.getResource((String) obj);
                                }
                            }).toArray(new IntFunction() { // from class: org.apache.tools.ant.taskdefs.Zip$$ExternalSyntheticLambda5
                                @Override // java.util.function.IntFunction
                                public final Object apply(int i2) {
                                    return Zip.lambda$executeMain$2(i2);
                                }
                            }), zipOutputStream);
                        }
                        if (zipOutputStream != null) {
                            zipOutputStream.setComment(this.comment);
                        }
                        finalizeZipOutputStream(zipOutputStream);
                        if (this.doUpdate && !fileRenameFile.delete()) {
                            log("Warning: unable to delete temporary file " + fileRenameFile.getName(), 1);
                        }
                        closeZout(zipOutputStream, true);
                        cleanUp();
                    } catch (Throwable th2) {
                        th = th2;
                    }
                } catch (IOException e) {
                    e = e;
                    file = fileRenameFile;
                    String str2 = "Problem creating " + this.archiveType + ": " + e.getMessage();
                    if ((!this.doUpdate || file != null) && !this.zipFile.delete()) {
                        str2 = str2 + " (and the archive is probably corrupt but I could not delete it)";
                    }
                    if (this.doUpdate && file != null) {
                        try {
                            FILE_UTILS.rename(file, this.zipFile);
                        } catch (IOException unused) {
                            str2 = str2 + " (and I couldn't rename the temporary file " + file.getName() + " back)";
                        }
                    }
                    throw new BuildException(str2, e, getLocation());
                }
            } catch (Throwable th3) {
                cleanUp();
                throw th3;
            }
        } catch (IOException e2) {
            e = e2;
        }
    }

    static /* synthetic */ Resource[] lambda$executeMain$2(int i) {
        return new Resource[i];
    }

    private File renameFile() {
        FileUtils fileUtils = FILE_UTILS;
        File fileCreateTempFile = fileUtils.createTempFile(getProject(), "zip", ".tmp", this.zipFile.getParentFile(), true, false);
        try {
            fileUtils.rename(this.zipFile, fileCreateTempFile);
            return fileCreateTempFile;
        } catch (IOException | SecurityException unused) {
            throw new BuildException("Unable to rename old file (%s) to temporary file", this.zipFile.getAbsolutePath());
        }
    }

    private void closeZout(ZipOutputStream zipOutputStream, boolean z) throws IOException {
        if (zipOutputStream == null) {
            return;
        }
        try {
            zipOutputStream.close();
        } catch (IOException e) {
            if (z) {
                throw e;
            }
        }
    }

    private void checkAttributesAndElements() {
        if (this.baseDir == null && this.resources.isEmpty() && this.groupfilesets.isEmpty() && "zip".equals(this.archiveType)) {
            throw new BuildException("basedir attribute must be set, or at least one resource collection must be given!");
        }
        if (this.zipFile == null) {
            throw new BuildException("You must specify the %s file to create!", this.archiveType);
        }
        String str = this.fixedModTime;
        if (str != null) {
            try {
                long time = DateUtils.parseLenientDateTime(str).getTime();
                this.modTimeMillis = time;
                if (this.roundUp) {
                    this.modTimeMillis = time + 1999;
                }
            } catch (ParseException unused) {
                throw new BuildException("Failed to parse date string %s.", this.fixedModTime);
            }
        }
        if (this.zipFile.exists() && !this.zipFile.isFile()) {
            throw new BuildException("%s is not a file.", this.zipFile);
        }
        if (this.zipFile.exists() && !this.zipFile.canWrite()) {
            throw new BuildException("%s is read-only.", this.zipFile);
        }
    }

    private void processDoUpdate() {
        if (!this.doUpdate || this.zipFile.exists()) {
            return;
        }
        this.doUpdate = false;
        logWhenWriting("ignoring update attribute as " + this.archiveType + " doesn't exist.", 4);
    }

    private void processGroupFilesets() {
        for (FileSet fileSet : this.groupfilesets) {
            logWhenWriting("Processing groupfileset ", 3);
            DirectoryScanner directoryScanner = fileSet.getDirectoryScanner(getProject());
            File basedir = directoryScanner.getBasedir();
            for (String str : directoryScanner.getIncludedFiles()) {
                logWhenWriting("Adding file " + str + " to fileset", 3);
                ZipFileSet zipFileSet = new ZipFileSet();
                zipFileSet.setProject(getProject());
                zipFileSet.setSrc(new File(basedir, str));
                add(zipFileSet);
                this.filesetsFromGroupfilesets.add(zipFileSet);
            }
        }
    }

    protected final boolean isAddingNewFiles() {
        return this.addingNewFiles;
    }

    /* JADX WARN: Code duplicated, block: B:100:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:43:0x00d4 A[Catch: all -> 0x01af, TryCatch #2 {all -> 0x01af, blocks: (B:41:0x00d0, B:43:0x00d4, B:45:0x00dc, B:47:0x00e2, B:50:0x00f9, B:52:0x00ff, B:56:0x0106, B:59:0x010f), top: B:93:0x00d0 }] */
    /* JADX WARN: Code duplicated, block: B:45:0x00dc A[Catch: all -> 0x01af, TryCatch #2 {all -> 0x01af, blocks: (B:41:0x00d0, B:43:0x00d4, B:45:0x00dc, B:47:0x00e2, B:50:0x00f9, B:52:0x00ff, B:56:0x0106, B:59:0x010f), top: B:93:0x00d0 }] */
    /* JADX WARN: Code duplicated, block: B:46:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:49:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:50:0x00f9 A[Catch: all -> 0x01af, TryCatch #2 {all -> 0x01af, blocks: (B:41:0x00d0, B:43:0x00d4, B:45:0x00dc, B:47:0x00e2, B:50:0x00f9, B:52:0x00ff, B:56:0x0106, B:59:0x010f), top: B:93:0x00d0 }] */
    /* JADX WARN: Code duplicated, block: B:52:0x00ff A[Catch: all -> 0x01af, TryCatch #2 {all -> 0x01af, blocks: (B:41:0x00d0, B:43:0x00d4, B:45:0x00dc, B:47:0x00e2, B:50:0x00f9, B:52:0x00ff, B:56:0x0106, B:59:0x010f), top: B:93:0x00d0 }] */
    /* JADX WARN: Code duplicated, block: B:54:0x0103  */
    /* JADX WARN: Code duplicated, block: B:55:0x0104  */
    /* JADX WARN: Code duplicated, block: B:59:0x010f A[Catch: all -> 0x01af, TRY_LEAVE, TryCatch #2 {all -> 0x01af, blocks: (B:41:0x00d0, B:43:0x00d4, B:45:0x00dc, B:47:0x00e2, B:50:0x00f9, B:52:0x00ff, B:56:0x0106, B:59:0x010f), top: B:93:0x00d0 }] */
    /* JADX WARN: Code duplicated, block: B:63:0x012d A[Catch: all -> 0x01a6, TryCatch #1 {all -> 0x01a6, blocks: (B:62:0x0126, B:63:0x012d, B:65:0x0143, B:68:0x016e, B:75:0x018c, B:74:0x0182, B:71:0x0177), top: B:91:0x0126 }] */
    /* JADX WARN: Code duplicated, block: B:65:0x0143 A[Catch: all -> 0x01a6, TryCatch #1 {all -> 0x01a6, blocks: (B:62:0x0126, B:63:0x012d, B:65:0x0143, B:68:0x016e, B:75:0x018c, B:74:0x0182, B:71:0x0177), top: B:91:0x0126 }] */
    /* JADX WARN: Code duplicated, block: B:66:0x0168  */
    /* JADX WARN: Code duplicated, block: B:71:0x0177 A[Catch: all -> 0x01a6, TryCatch #1 {all -> 0x01a6, blocks: (B:62:0x0126, B:63:0x012d, B:65:0x0143, B:68:0x016e, B:75:0x018c, B:74:0x0182, B:71:0x0177), top: B:91:0x0126 }] */
    /* JADX WARN: Code duplicated, block: B:73:0x017f  */
    /* JADX WARN: Code duplicated, block: B:74:0x0182 A[Catch: all -> 0x01a6, TryCatch #1 {all -> 0x01a6, blocks: (B:62:0x0126, B:63:0x012d, B:65:0x0143, B:68:0x016e, B:75:0x018c, B:74:0x0182, B:71:0x0177), top: B:91:0x0126 }] */
    /* JADX WARN: Code duplicated, block: B:81:0x01ab  */
    protected final void addResources(FileSet fileSet, Resource[] resourceArr, ZipOutputStream zipOutputStream) throws Throwable {
        String prefix;
        String fullpath;
        int dirMode;
        int fileMode;
        ArchiveFileSet archiveFileSet;
        String str;
        ZipFile zipFile;
        boolean z;
        File dir;
        ZipFile zipFile2;
        int length;
        int i;
        ZipFile zipFile3;
        Resource resource;
        String name;
        String strReplace;
        int i2;
        int i3;
        String str2;
        int unixMode;
        File src;
        String str3;
        if (fileSet instanceof ArchiveFileSet) {
            ArchiveFileSet archiveFileSet2 = (ArchiveFileSet) fileSet;
            prefix = archiveFileSet2.getPrefix(getProject());
            archiveFileSet = archiveFileSet2;
            fullpath = archiveFileSet2.getFullpath(getProject());
            dirMode = archiveFileSet2.getDirMode(getProject());
            fileMode = archiveFileSet2.getFileMode(getProject());
        } else {
            prefix = "";
            fullpath = "";
            dirMode = 16877;
            fileMode = 33188;
            archiveFileSet = null;
        }
        if (!prefix.isEmpty() && !fullpath.isEmpty()) {
            throw new BuildException("Both prefix and fullpath attributes must not be set on the same fileset.");
        }
        if (resourceArr.length != 1 && !fullpath.isEmpty()) {
            throw new BuildException("fullpath attribute may only be specified for filesets that specify a single file.");
        }
        if (prefix.isEmpty()) {
            str = prefix;
        } else {
            if (!prefix.endsWith("/") && !prefix.endsWith("\\")) {
                prefix = prefix + "/";
            }
            str = prefix;
            addParentDirs(null, str, zipOutputStream, "", dirMode);
        }
        if (archiveFileSet != null) {
            try {
                if (archiveFileSet.getSrc(getProject()) == null) {
                    dir = fileSet.getDir(getProject());
                    z = true;
                    zipFile2 = null;
                } else if (archiveFileSet instanceof ZipFileSet) {
                    zipFile2 = new ZipFile(archiveFileSet.getSrc(getProject()), this.encoding);
                    z = false;
                    dir = null;
                } else {
                    z = false;
                    dir = null;
                    zipFile2 = null;
                }
                try {
                    length = resourceArr.length;
                    i = 0;
                    while (i < length) {
                        resource = resourceArr[i];
                        if (fullpath.isEmpty()) {
                            name = resource.getName();
                        } else {
                            name = fullpath;
                        }
                        strReplace = name.replace(File.separatorChar, FastIgnoreRule.PATH_SEPARATOR);
                        if (!strReplace.isEmpty()) {
                            i2 = i;
                            i3 = length;
                            zipFile = zipFile2;
                            str3 = str;
                        } else if (resource.isDirectory()) {
                            if (this.doFilesonly) {
                                i2 = i;
                                i3 = length;
                                zipFile = zipFile2;
                                str3 = str;
                            } else {
                                i2 = i;
                                i3 = length;
                                zipFile = zipFile2;
                                String str4 = str;
                                try {
                                    addDirectoryResource(resource, strReplace, str, dir, zipOutputStream, dirMode, (archiveFileSet == null && archiveFileSet.hasDirModeBeenSet()) ? dirMode : getUnixMode(resource, zipFile2, dirMode));
                                    str3 = str4;
                                } catch (Throwable th) {
                                    th = th;
                                }
                            }
                        } else {
                            i2 = i;
                            i3 = length;
                            zipFile = zipFile2;
                            str2 = str;
                            addParentDirs(dir, strReplace, zipOutputStream, str2, dirMode);
                            if (z) {
                                zipFile(FILE_UTILS.resolveFile(dir, resource.getName()), zipOutputStream, str2 + strReplace, fileMode);
                                str3 = str2;
                            } else {
                                if (archiveFileSet == null && archiveFileSet.hasFileModeBeenSet()) {
                                    unixMode = fileMode;
                                } else {
                                    unixMode = getUnixMode(resource, zipFile, fileMode);
                                }
                                if (archiveFileSet == null) {
                                    src = null;
                                } else {
                                    src = archiveFileSet.getSrc(getProject());
                                }
                                str3 = str2;
                                addResource(resource, strReplace, str2, zipOutputStream, unixMode, zipFile, src);
                            }
                        }
                        i = i2 + 1;
                        zipFile2 = zipFile;
                        length = i3;
                        str = str3;
                    }
                    zipFile3 = zipFile2;
                    if (zipFile3 != null) {
                        zipFile3.close();
                        return;
                    }
                    return;
                } catch (Throwable th2) {
                    th = th2;
                    zipFile = zipFile2;
                }
            } catch (Throwable th3) {
                th = th3;
                zipFile = null;
            }
        } else {
            dir = fileSet.getDir(getProject());
            z = true;
            zipFile2 = null;
            length = resourceArr.length;
            i = 0;
            while (i < length) {
                resource = resourceArr[i];
                if (fullpath.isEmpty()) {
                    name = resource.getName();
                } else {
                    name = fullpath;
                }
                strReplace = name.replace(File.separatorChar, FastIgnoreRule.PATH_SEPARATOR);
                if (!strReplace.isEmpty()) {
                    i2 = i;
                    i3 = length;
                    zipFile = zipFile2;
                    str3 = str;
                } else if (resource.isDirectory()) {
                    if (this.doFilesonly) {
                        i2 = i;
                        i3 = length;
                        zipFile = zipFile2;
                        str3 = str;
                    } else {
                        i2 = i;
                        i3 = length;
                        zipFile = zipFile2;
                        String str5 = str;
                        addDirectoryResource(resource, strReplace, str, dir, zipOutputStream, dirMode, (archiveFileSet == null && archiveFileSet.hasDirModeBeenSet()) ? dirMode : getUnixMode(resource, zipFile2, dirMode));
                        str3 = str5;
                    }
                } else {
                    i2 = i;
                    i3 = length;
                    zipFile = zipFile2;
                    str2 = str;
                    addParentDirs(dir, strReplace, zipOutputStream, str2, dirMode);
                    if (z) {
                        zipFile(FILE_UTILS.resolveFile(dir, resource.getName()), zipOutputStream, str2 + strReplace, fileMode);
                        str3 = str2;
                    } else {
                        if (archiveFileSet == null) {
                            unixMode = getUnixMode(resource, zipFile, fileMode);
                        } else {
                            unixMode = getUnixMode(resource, zipFile, fileMode);
                        }
                        if (archiveFileSet == null) {
                            src = null;
                        } else {
                            src = archiveFileSet.getSrc(getProject());
                        }
                        str3 = str2;
                        addResource(resource, strReplace, str2, zipOutputStream, unixMode, zipFile, src);
                    }
                }
                i = i2 + 1;
                zipFile2 = zipFile;
                length = i3;
                str = str3;
            }
            zipFile3 = zipFile2;
            if (zipFile3 != null) {
                zipFile3.close();
                return;
            }
            return;
        }
        if (zipFile != null) {
            zipFile.close();
        }
        throw th;
    }

    private void addDirectoryResource(Resource resource, String str, String str2, File file, ZipOutputStream zipOutputStream, int i, int i2) throws IOException {
        if (!str.endsWith("/")) {
            str = str + "/";
        }
        int iLastIndexOf = str.lastIndexOf(47, str.length() - 2);
        if (iLastIndexOf != -1) {
            addParentDirs(file, str.substring(0, iLastIndexOf + 1), zipOutputStream, str2, i);
        }
        zipDir(resource, zipOutputStream, str2 + str, i2, resource instanceof ZipResource ? ((ZipResource) resource).getExtraFields() : null);
    }

    private int getUnixMode(Resource resource, ZipFile zipFile, int i) {
        if (zipFile == null) {
            return resource instanceof ArchiveResource ? ((ArchiveResource) resource).getMode() : i;
        }
        int unixMode = zipFile.getEntry(resource.getName()).getUnixMode();
        return ((unixMode == 0 || unixMode == 16384) && !this.preserve0Permissions) ? i : unixMode;
    }

    private void addResource(Resource resource, String str, String str2, ZipOutputStream zipOutputStream, int i, ZipFile zipFile, File file) throws IOException {
        if (zipFile != null) {
            ZipEntry entry = zipFile.getEntry(resource.getName());
            if (entry != null) {
                boolean z = this.doCompress;
                if (this.keepCompression) {
                    this.doCompress = entry.getMethod() == 8;
                }
                try {
                    BufferedInputStream bufferedInputStream = new BufferedInputStream(zipFile.getInputStream(entry));
                    try {
                        zipFile(bufferedInputStream, zipOutputStream, str2 + str, entry.getTime(), file, i, entry.getExtraFields(true));
                        bufferedInputStream.close();
                        this.doCompress = z;
                        return;
                    } catch (Throwable th) {
                        try {
                            bufferedInputStream.close();
                            throw th;
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                            throw th;
                        }
                    }
                } catch (Throwable th3) {
                    this.doCompress = z;
                    throw th3;
                }
            }
            return;
        }
        BufferedInputStream bufferedInputStream2 = new BufferedInputStream(resource.getInputStream());
        try {
            zipFile(bufferedInputStream2, zipOutputStream, str2 + str, resource.getLastModified(), file, i, resource instanceof ZipResource ? ((ZipResource) resource).getExtraFields() : null);
            bufferedInputStream2.close();
        } catch (Throwable th4) {
            try {
                bufferedInputStream2.close();
                throw th4;
            } catch (Throwable th5) {
                th4.addSuppressed(th5);
                throw th4;
            }
        }
    }

    protected final void addResources(ResourceCollection resourceCollection, Resource[] resourceArr, ZipOutputStream zipOutputStream) throws Throwable {
        if (resourceCollection instanceof FileSet) {
            addResources((FileSet) resourceCollection, resourceArr, zipOutputStream);
            return;
        }
        for (Resource resource : resourceArr) {
            String name = resource.getName();
            if (name != null) {
                String strReplace = name.replace(File.separatorChar, FastIgnoreRule.PATH_SEPARATOR);
                if (!strReplace.isEmpty() && (!resource.isDirectory() || !this.doFilesonly)) {
                    FileProvider fileProvider = (FileProvider) resource.as(FileProvider.class);
                    File baseDir = fileProvider != null ? ResourceUtils.asFileResource(fileProvider).getBaseDir() : null;
                    if (resource.isDirectory()) {
                        addDirectoryResource(resource, strReplace, "", baseDir, zipOutputStream, 16877, 16877);
                    } else {
                        addParentDirs(baseDir, strReplace, zipOutputStream, "", 16877);
                        if (fileProvider != null) {
                            zipFile(fileProvider.getFile(), zipOutputStream, strReplace, 33188);
                        } else {
                            addResource(resource, strReplace, "", zipOutputStream, 33188, null, null);
                        }
                    }
                }
            }
        }
    }

    protected boolean createEmptyZip(File file) throws BuildException {
        if (!this.skipWriting) {
            log("Note: creating empty " + this.archiveType + " archive " + file, 2);
        }
        try {
            OutputStream outputStreamNewOutputStream = Files.newOutputStream(file.toPath(), new OpenOption[0]);
            try {
                byte[] bArr = new byte[22];
                bArr[0] = 80;
                bArr[1] = TarConstants.LF_GNUTYPE_LONGLINK;
                bArr[2] = 5;
                bArr[3] = 6;
                outputStreamNewOutputStream.write(bArr);
                if (outputStreamNewOutputStream != null) {
                    outputStreamNewOutputStream.close();
                }
                return true;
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
        } catch (IOException e) {
            throw new BuildException("Could not create empty ZIP archive (" + e.getMessage() + ")", e, getLocation());
        }
    }

    private synchronized ZipScanner getZipScanner() {
        if (this.zs == null) {
            ZipScanner zipScanner = new ZipScanner();
            this.zs = zipScanner;
            zipScanner.setEncoding(this.encoding);
            this.zs.setSrc(this.zipFile);
        }
        return this.zs;
    }

    protected ArchiveState getResourcesToAdd(ResourceCollection[] resourceCollectionArr, File file, boolean z) throws BuildException {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (ResourceCollection resourceCollection : resourceCollectionArr) {
            if (resourceCollection instanceof FileSet) {
                arrayList.add((FileSet) resourceCollection);
            } else {
                arrayList2.add(resourceCollection);
            }
        }
        ResourceCollection[] resourceCollectionArr2 = (ResourceCollection[]) arrayList2.toArray(new ResourceCollection[0]);
        ArchiveState nonFileSetResourcesToAdd = getNonFileSetResourcesToAdd(resourceCollectionArr2, file, z);
        ArchiveState resourcesToAdd = getResourcesToAdd((FileSet[]) arrayList.toArray(new FileSet[0]), file, nonFileSetResourcesToAdd.isOutOfDate());
        if (!nonFileSetResourcesToAdd.isOutOfDate() && resourcesToAdd.isOutOfDate()) {
            nonFileSetResourcesToAdd = getNonFileSetResourcesToAdd(resourceCollectionArr2, file, true);
        }
        Resource[][] resourceArr = new Resource[resourceCollectionArr.length][];
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < resourceCollectionArr.length; i3++) {
            if (resourceCollectionArr[i3] instanceof FileSet) {
                resourceArr[i3] = resourcesToAdd.getResourcesToAdd()[i2];
                i2++;
            } else {
                resourceArr[i3] = nonFileSetResourcesToAdd.getResourcesToAdd()[i];
                i++;
            }
        }
        return new ArchiveState(resourcesToAdd.isOutOfDate(), resourceArr);
    }

    protected ArchiveState getResourcesToAdd(FileSet[] fileSetArr, File file, boolean z) throws BuildException {
        Resource[][] resourceArrGrabResources = grabResources(fileSetArr);
        if (isEmpty(resourceArrGrabResources)) {
            if (Boolean.FALSE.equals(HAVE_NON_FILE_SET_RESOURCES_TO_ADD.get())) {
                if (z && this.doUpdate) {
                    return new ArchiveState(true, resourceArrGrabResources);
                }
                if (MSVSSConstants.WRITABLE_SKIP.equals(this.emptyBehavior)) {
                    if (this.doUpdate) {
                        logWhenWriting(this.archiveType + " archive " + file + " not updated because no new files were included.", 3);
                    } else {
                        logWhenWriting("Warning: skipping " + this.archiveType + " archive " + file + " because no files were included.", 1);
                    }
                } else {
                    if ("fail".equals(this.emptyBehavior)) {
                        throw new BuildException("Cannot create " + this.archiveType + " archive " + file + ": no files were included.", getLocation());
                    }
                    if (!file.exists()) {
                        z = true;
                    }
                }
            }
            return new ArchiveState(z, resourceArrGrabResources);
        }
        if (!file.exists()) {
            return new ArchiveState(true, resourceArrGrabResources);
        }
        if (z && !this.doUpdate) {
            return new ArchiveState(true, resourceArrGrabResources);
        }
        Resource[][] resourceArr = new Resource[fileSetArr.length][];
        for (int i = 0; i < fileSetArr.length; i++) {
            if (!(this.fileset instanceof ZipFileSet) || ((ZipFileSet) this.fileset).getSrc(getProject()) == null) {
                File dir = fileSetArr[i].getDir(getProject());
                int i2 = 0;
                while (true) {
                    Resource[] resourceArr2 = resourceArrGrabResources[i];
                    if (i2 >= resourceArr2.length) {
                        break;
                    }
                    if (FILE_UTILS.resolveFile(dir, resourceArr2[i2].getName()).equals(file)) {
                        throw new BuildException("A zip file cannot include itself", getLocation());
                    }
                    i2++;
                }
            }
        }
        for (int i3 = 0; i3 < fileSetArr.length; i3++) {
            if (resourceArrGrabResources[i3].length == 0) {
                resourceArr[i3] = new Resource[0];
            } else {
                FileNameMapper identityMapper = new IdentityMapper();
                FileSet fileSet = fileSetArr[i3];
                if (fileSet instanceof ZipFileSet) {
                    ZipFileSet zipFileSet = (ZipFileSet) fileSet;
                    if (zipFileSet.getFullpath(getProject()) != null && !zipFileSet.getFullpath(getProject()).isEmpty()) {
                        identityMapper = new MergingMapper();
                        identityMapper.setTo(zipFileSet.getFullpath(getProject()));
                    } else if (zipFileSet.getPrefix(getProject()) != null && !zipFileSet.getPrefix(getProject()).isEmpty()) {
                        identityMapper = new GlobPatternMapper();
                        identityMapper.setFrom(Marker.ANY_MARKER);
                        String prefix = zipFileSet.getPrefix(getProject());
                        if (!prefix.endsWith("/") && !prefix.endsWith("\\")) {
                            prefix = prefix + "/";
                        }
                        identityMapper.setTo(prefix + Marker.ANY_MARKER);
                    }
                }
                Resource[] resourceArrSelectOutOfDateResources = selectOutOfDateResources(resourceArrGrabResources[i3], identityMapper);
                resourceArr[i3] = resourceArrSelectOutOfDateResources;
                z = z || resourceArrSelectOutOfDateResources.length > 0;
                if (z && !this.doUpdate) {
                    break;
                }
            }
        }
        if (z && !this.doUpdate) {
            return new ArchiveState(true, resourceArrGrabResources);
        }
        return new ArchiveState(z, resourceArr);
    }

    protected ArchiveState getNonFileSetResourcesToAdd(ResourceCollection[] resourceCollectionArr, File file, boolean z) throws BuildException {
        Resource[][] resourceArrGrabNonFileSetResources = grabNonFileSetResources(resourceCollectionArr);
        boolean zIsEmpty = isEmpty(resourceArrGrabNonFileSetResources);
        HAVE_NON_FILE_SET_RESOURCES_TO_ADD.set(Boolean.valueOf(!zIsEmpty));
        if (zIsEmpty) {
            return new ArchiveState(z, resourceArrGrabNonFileSetResources);
        }
        if (!file.exists()) {
            return new ArchiveState(true, resourceArrGrabNonFileSetResources);
        }
        if (z && !this.doUpdate) {
            return new ArchiveState(true, resourceArrGrabNonFileSetResources);
        }
        Resource[][] resourceArr = new Resource[resourceCollectionArr.length][];
        for (int i = 0; i < resourceCollectionArr.length; i++) {
            if (resourceArrGrabNonFileSetResources[i].length != 0) {
                int i2 = 0;
                while (true) {
                    Resource[] resourceArr2 = resourceArrGrabNonFileSetResources[i];
                    if (i2 < resourceArr2.length) {
                        FileProvider fileProvider = (FileProvider) resourceArr2[i2].as(FileProvider.class);
                        if (fileProvider != null && file.equals(fileProvider.getFile())) {
                            throw new BuildException("A zip file cannot include itself", getLocation());
                        }
                        i2++;
                    } else {
                        Resource[] resourceArrSelectOutOfDateResources = selectOutOfDateResources(resourceArr2, new IdentityMapper());
                        resourceArr[i] = resourceArrSelectOutOfDateResources;
                        z = z || resourceArrSelectOutOfDateResources.length > 0;
                        if (z && !this.doUpdate) {
                            break;
                        }
                        break;
                    }
                }
            } else {
                resourceArr[i] = new Resource[0];
            }
        }
        if (z && !this.doUpdate) {
            return new ArchiveState(true, resourceArrGrabNonFileSetResources);
        }
        return new ArchiveState(z, resourceArr);
    }

    private Resource[] selectOutOfDateResources(Resource[] resourceArr, FileNameMapper fileNameMapper) {
        Resource[] resourceArrSelectOutOfDateSources = ResourceUtils.selectOutOfDateSources(this, selectFileResources(resourceArr), fileNameMapper, getZipScanner(), FileUtils.FAT_FILE_TIMESTAMP_GRANULARITY);
        if (this.doFilesonly) {
            return resourceArrSelectOutOfDateSources;
        }
        Union union = new Union();
        union.addAll(Arrays.asList(selectDirectoryResources(resourceArr)));
        ResourceCollection resourceCollectionSelectSources = ResourceUtils.selectSources(this, union, fileNameMapper, getZipScanner(), MISSING_DIR_PROVIDER);
        if (resourceCollectionSelectSources.isEmpty()) {
            return resourceArrSelectOutOfDateSources;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(Arrays.asList(((Union) resourceCollectionSelectSources).listResources()));
        arrayList.addAll(Arrays.asList(resourceArrSelectOutOfDateSources));
        return (Resource[]) arrayList.toArray(resourceArrSelectOutOfDateSources);
    }

    protected Resource[][] grabResources(FileSet[] fileSetArr) {
        Resource[][] resourceArr = new Resource[fileSetArr.length][];
        for (int i = 0; i < fileSetArr.length; i++) {
            FileSet fileSet = fileSetArr[i];
            boolean z = true;
            if (fileSet instanceof ZipFileSet) {
                ZipFileSet zipFileSet = (ZipFileSet) fileSet;
                if (!zipFileSet.getPrefix(getProject()).isEmpty() || !zipFileSet.getFullpath(getProject()).isEmpty()) {
                    z = false;
                }
            }
            DirectoryScanner directoryScanner = fileSetArr[i].getDirectoryScanner(getProject());
            if (directoryScanner instanceof ZipScanner) {
                ((ZipScanner) directoryScanner).setEncoding(this.encoding);
            }
            Vector vector = new Vector();
            if (!this.doFilesonly) {
                for (String str : directoryScanner.getIncludedDirectories()) {
                    if (!str.isEmpty() || !z) {
                        vector.add(directoryScanner.getResource(str));
                    }
                }
            }
            for (String str2 : directoryScanner.getIncludedFiles()) {
                if (!str2.isEmpty() || !z) {
                    vector.add(directoryScanner.getResource(str2));
                }
            }
            resourceArr[i] = (Resource[]) vector.toArray(new Resource[0]);
        }
        return resourceArr;
    }

    protected Resource[][] grabNonFileSetResources(ResourceCollection[] resourceCollectionArr) {
        Resource[][] resourceArr = new Resource[resourceCollectionArr.length][];
        for (int i = 0; i < resourceCollectionArr.length; i++) {
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            for (Resource resource : resourceCollectionArr[i]) {
                if (resource.isDirectory()) {
                    arrayList.add(resource);
                } else if (resource.isExists()) {
                    arrayList2.add(resource);
                }
            }
            arrayList.sort(Comparator.comparing(new Sync$MyCopy$$ExternalSyntheticLambda0()));
            ArrayList arrayList3 = new ArrayList(arrayList);
            arrayList3.addAll(arrayList2);
            resourceArr[i] = (Resource[]) arrayList3.toArray(new Resource[0]);
        }
        return resourceArr;
    }

    protected void zipDir(File file, ZipOutputStream zipOutputStream, String str, int i) throws IOException {
        zipDir(file, zipOutputStream, str, i, (ZipExtraField[]) null);
    }

    protected void zipDir(File file, ZipOutputStream zipOutputStream, String str, int i, ZipExtraField[] zipExtraFieldArr) throws IOException {
        zipDir(file == null ? null : new FileResource(file), zipOutputStream, str, i, zipExtraFieldArr);
    }

    protected void zipDir(Resource resource, ZipOutputStream zipOutputStream, String str, int i, ZipExtraField[] zipExtraFieldArr) throws IOException {
        if (this.doFilesonly) {
            logWhenWriting("skipping directory " + str + " for file-only archive", 3);
            return;
        }
        if (this.addedDirs.get(str) != null) {
            return;
        }
        logWhenWriting("adding directory " + str, 3);
        this.addedDirs.put(str, str);
        if (this.skipWriting) {
            return;
        }
        ZipEntry zipEntry = new ZipEntry(str);
        int i2 = this.roundUp ? ROUNDUP_MILLIS : 0;
        if (this.fixedModTime != null) {
            zipEntry.setTime(this.modTimeMillis);
        } else if (resource != null && resource.isExists()) {
            zipEntry.setTime(resource.getLastModified() + ((long) i2));
        } else {
            zipEntry.setTime(System.currentTimeMillis() + ((long) i2));
        }
        zipEntry.setSize(0L);
        zipEntry.setMethod(0);
        zipEntry.setCrc(EMPTY_CRC);
        zipEntry.setUnixMode(i);
        if (zipExtraFieldArr != null) {
            zipEntry.setExtraFields(zipExtraFieldArr);
        }
        zipOutputStream.putNextEntry(zipEntry);
    }

    protected final ZipExtraField[] getCurrentExtraFields() {
        return CURRENT_ZIP_EXTRA.get();
    }

    protected final void setCurrentExtraFields(ZipExtraField[] zipExtraFieldArr) {
        CURRENT_ZIP_EXTRA.set(zipExtraFieldArr);
    }

    protected void zipFile(InputStream inputStream, ZipOutputStream zipOutputStream, String str, long j, File file, int i) throws IOException {
        if (this.entries.containsKey(str)) {
            if ("preserve".equals(this.duplicate)) {
                logWhenWriting(str + " already added, skipping", 2);
                return;
            } else {
                if ("fail".equals(this.duplicate)) {
                    throw new BuildException("Duplicate file %s was found and the duplicate attribute is 'fail'.", str);
                }
                logWhenWriting("duplicate file " + str + " found, adding.", 3);
            }
        } else {
            logWhenWriting("adding entry " + str, 3);
        }
        this.entries.put(str, str);
        if (!this.skipWriting) {
            ZipEntry zipEntry = new ZipEntry(str);
            if (this.fixedModTime != null) {
                j = this.modTimeMillis;
            }
            zipEntry.setTime(j);
            zipEntry.setMethod(this.doCompress ? 8 : 0);
            if (!inputStream.markSupported()) {
                inputStream = new BufferedInputStream(inputStream);
            }
            if (!zipOutputStream.isSeekable() && !this.doCompress) {
                CRC32 crc32 = new CRC32();
                inputStream.mark(Integer.MAX_VALUE);
                byte[] bArr = new byte[8192];
                long j2 = 0;
                int i2 = 0;
                do {
                    j2 += (long) i2;
                    crc32.update(bArr, 0, i2);
                    i2 = inputStream.read(bArr, 0, 8192);
                } while (i2 != -1);
                inputStream.reset();
                zipEntry.setSize(j2);
                zipEntry.setCrc(crc32.getValue());
            }
            zipEntry.setUnixMode(i);
            ZipExtraField[] currentExtraFields = getCurrentExtraFields();
            if (currentExtraFields != null) {
                zipEntry.setExtraFields(currentExtraFields);
            }
            zipOutputStream.putNextEntry(zipEntry);
            byte[] bArr2 = new byte[8192];
            int i3 = 0;
            do {
                if (i3 != 0) {
                    zipOutputStream.write(bArr2, 0, i3);
                }
                i3 = inputStream.read(bArr2, 0, 8192);
            } while (i3 != -1);
        }
        this.addedFiles.add(str);
    }

    protected final void zipFile(InputStream inputStream, ZipOutputStream zipOutputStream, String str, long j, File file, int i, ZipExtraField[] zipExtraFieldArr) throws IOException {
        try {
            setCurrentExtraFields(zipExtraFieldArr);
            zipFile(inputStream, zipOutputStream, str, j, file, i);
        } finally {
            setCurrentExtraFields(null);
        }
    }

    protected void zipFile(File file, ZipOutputStream zipOutputStream, String str, int i) throws IOException {
        if (file.equals(this.zipFile)) {
            throw new BuildException("A zip file cannot include itself", getLocation());
        }
        BufferedInputStream bufferedInputStream = new BufferedInputStream(Files.newInputStream(file.toPath(), new OpenOption[0]));
        try {
            zipFile(bufferedInputStream, zipOutputStream, str, file.lastModified() + ((long) (this.roundUp ? ROUNDUP_MILLIS : 0)), null, i);
            bufferedInputStream.close();
        } catch (Throwable th) {
            try {
                bufferedInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    protected final void addParentDirs(File file, String str, ZipOutputStream zipOutputStream, String str2, int i) throws IOException {
        File file2;
        if (this.doFilesonly) {
            return;
        }
        Stack stack = new Stack();
        int length = str.length();
        while (true) {
            length = str.lastIndexOf(47, length - 1);
            if (length == -1) {
                break;
            }
            String strSubstring = str.substring(0, length + 1);
            if (this.addedDirs.get(str2 + strSubstring) != null) {
                break;
            } else {
                stack.push(strSubstring);
            }
        }
        while (!stack.isEmpty()) {
            String str3 = (String) stack.pop();
            if (file != null) {
                file2 = new File(file, str3);
            } else {
                file2 = new File(str3);
            }
            zipDir(file2, zipOutputStream, str2 + str3, i);
        }
    }

    protected void cleanUp() {
        this.addedDirs.clear();
        this.addedFiles.clear();
        this.entries.clear();
        this.addingNewFiles = false;
        this.doUpdate = this.savedDoUpdate;
        this.resources.removeAll(this.filesetsFromGroupfilesets);
        this.filesetsFromGroupfilesets.clear();
        HAVE_NON_FILE_SET_RESOURCES_TO_ADD.set(Boolean.FALSE);
    }

    public void reset() {
        this.resources.clear();
        this.zipFile = null;
        this.baseDir = null;
        this.groupfilesets.clear();
        this.duplicate = "add";
        this.archiveType = "zip";
        this.doCompress = true;
        this.emptyBehavior = MSVSSConstants.WRITABLE_SKIP;
        this.doUpdate = false;
        this.doFilesonly = false;
        this.encoding = null;
    }

    protected static final boolean isEmpty(Resource[][] resourceArr) {
        for (Resource[] resourceArr2 : resourceArr) {
            if (resourceArr2.length > 0) {
                return false;
            }
        }
        return true;
    }

    protected Resource[] selectFileResources(Resource[] resourceArr) {
        return selectResources(resourceArr, new ResourceSelector() { // from class: org.apache.tools.ant.taskdefs.Zip$$ExternalSyntheticLambda2
            @Override // org.apache.tools.ant.types.resources.selectors.ResourceSelector
            public final boolean isSelected(Resource resource) {
                return this.f$0.m2090lambda$selectFileResources$4$orgapachetoolsanttaskdefsZip(resource);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$selectFileResources$4$org-apache-tools-ant-taskdefs-Zip, reason: not valid java name */
    /* synthetic */ boolean m2090lambda$selectFileResources$4$orgapachetoolsanttaskdefsZip(Resource resource) {
        if (!resource.isDirectory()) {
            return true;
        }
        if (!this.doFilesonly) {
            return false;
        }
        logWhenWriting("Ignoring directory " + resource.getName() + " as only files will be added.", 3);
        return false;
    }

    protected Resource[] selectDirectoryResources(Resource[] resourceArr) {
        return selectResources(resourceArr, new ResourceSelector() { // from class: org.apache.tools.ant.taskdefs.Zip$$ExternalSyntheticLambda3
            @Override // org.apache.tools.ant.types.resources.selectors.ResourceSelector
            public final boolean isSelected(Resource resource) {
                return resource.isDirectory();
            }
        });
    }

    protected Resource[] selectResources(Resource[] resourceArr, final ResourceSelector resourceSelector) {
        if (resourceArr.length == 0) {
            return resourceArr;
        }
        Stream streamOf = Stream.of((Object[]) resourceArr);
        Objects.requireNonNull(resourceSelector);
        Resource[] resourceArr2 = (Resource[]) streamOf.filter(new Predicate() { // from class: org.apache.tools.ant.taskdefs.Zip$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return resourceSelector.isSelected((Resource) obj);
            }
        }).toArray(new IntFunction() { // from class: org.apache.tools.ant.taskdefs.Zip$$ExternalSyntheticLambda1
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return Zip.lambda$selectResources$5(i);
            }
        });
        return resourceArr2.length == resourceArr.length ? resourceArr : resourceArr2;
    }

    static /* synthetic */ Resource[] lambda$selectResources$5(int i) {
        return new Resource[i];
    }

    protected void logWhenWriting(String str, int i) {
        if (this.skipWriting) {
            return;
        }
        log(str, i);
    }

    public static class Duplicate extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"add", "preserve", "fail"};
        }
    }

    public static class ArchiveState {
        private final boolean outOfDate;
        private final Resource[][] resourcesToAdd;

        ArchiveState(boolean z, Resource[][] resourceArr) {
            this.outOfDate = z;
            this.resourcesToAdd = resourceArr;
        }

        public boolean isOutOfDate() {
            return this.outOfDate;
        }

        public Resource[][] getResourcesToAdd() {
            return this.resourcesToAdd;
        }

        public boolean isWithoutAnyResources() {
            Resource[][] resourceArr = this.resourcesToAdd;
            if (resourceArr == null) {
                return true;
            }
            for (Resource[] resourceArr2 : resourceArr) {
                if (resourceArr2 != null && resourceArr2.length > 0) {
                    return false;
                }
            }
            return true;
        }
    }

    public static final class UnicodeExtraField extends EnumeratedAttribute {
        private static final String ALWAYS_KEY = "always";
        public static final UnicodeExtraField NEVER;
        private static final String NEVER_KEY = "never";
        private static final String N_E_KEY = "not-encodeable";
        private static final Map<String, ZipOutputStream.UnicodeExtraFieldPolicy> POLICIES;

        static {
            HashMap map = new HashMap();
            POLICIES = map;
            map.put("never", ZipOutputStream.UnicodeExtraFieldPolicy.NEVER);
            map.put("always", ZipOutputStream.UnicodeExtraFieldPolicy.ALWAYS);
            map.put(N_E_KEY, ZipOutputStream.UnicodeExtraFieldPolicy.NOT_ENCODEABLE);
            NEVER = new UnicodeExtraField("never");
        }

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"never", "always", N_E_KEY};
        }

        private UnicodeExtraField(String str) {
            setValue(str);
        }

        public UnicodeExtraField() {
        }

        public ZipOutputStream.UnicodeExtraFieldPolicy getPolicy() {
            return POLICIES.get(getValue());
        }
    }

    public static final class Zip64ModeAttribute extends EnumeratedAttribute {
        private static final String ALWAYS_KEY = "always";
        public static final Zip64ModeAttribute AS_NEEDED;
        private static final String A_N_KEY = "as-needed";
        private static final Map<String, Zip64Mode> MODES;
        public static final Zip64ModeAttribute NEVER;
        private static final String NEVER_KEY = "never";

        static {
            HashMap map = new HashMap();
            MODES = map;
            map.put("never", Zip64Mode.Never);
            map.put("always", Zip64Mode.Always);
            map.put(A_N_KEY, Zip64Mode.AsNeeded);
            NEVER = new Zip64ModeAttribute("never");
            AS_NEEDED = new Zip64ModeAttribute(A_N_KEY);
        }

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"never", "always", A_N_KEY};
        }

        private Zip64ModeAttribute(String str) {
            setValue(str);
        }

        public Zip64ModeAttribute() {
        }

        public Zip64Mode getMode() {
            return MODES.get(getValue());
        }
    }
}
