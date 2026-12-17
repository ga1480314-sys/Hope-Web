package org.apache.tools.ant.taskdefs;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Date;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Vector;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.Mapper;
import org.apache.tools.ant.types.PatternSet;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.Union;
import org.apache.tools.ant.types.selectors.SelectorUtils;
import org.apache.tools.ant.util.FileNameMapper;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.IdentityMapper;
import org.apache.tools.zip.ZipEntry;
import org.apache.tools.zip.ZipFile;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class Expand extends Task {
    private static final int BUFFER_SIZE = 1024;
    public static final String ERROR_MULTIPLE_MAPPERS = "Cannot define more than one mapper";
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    public static final String NATIVE_ENCODING = "native-encoding";
    private Boolean allowFilesToEscapeDest;
    private File dest;
    private String encoding;
    private boolean failOnEmptyArchive;
    private Mapper mapperElement;
    private boolean overwrite;
    private List<PatternSet> patternsets;
    private Union resources;
    private boolean resourcesSpecified;
    private boolean scanForUnicodeExtraFields;
    private File source;
    private boolean stripAbsolutePathSpec;

    public Expand() {
        this("UTF8");
    }

    protected Expand(String str) {
        this.overwrite = true;
        this.mapperElement = null;
        this.patternsets = new Vector();
        this.resources = new Union();
        this.resourcesSpecified = false;
        this.failOnEmptyArchive = false;
        this.stripAbsolutePathSpec = true;
        this.scanForUnicodeExtraFields = true;
        this.allowFilesToEscapeDest = null;
        this.encoding = str;
    }

    public void setFailOnEmptyArchive(boolean z) {
        this.failOnEmptyArchive = z;
    }

    public boolean getFailOnEmptyArchive() {
        return this.failOnEmptyArchive;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if ("expand".equals(getTaskType())) {
            log("!! expand is deprecated. Use unzip instead. !!");
        }
        if (this.source == null && !this.resourcesSpecified) {
            throw new BuildException("src attribute and/or resources must be specified");
        }
        File file = this.dest;
        if (file == null) {
            throw new BuildException("Dest attribute must be specified");
        }
        if (file.exists() && !this.dest.isDirectory()) {
            throw new BuildException("Dest must be a directory.", getLocation());
        }
        File file2 = this.source;
        if (file2 != null) {
            if (file2.isDirectory()) {
                throw new BuildException("Src must not be a directory. Use nested filesets instead.", getLocation());
            }
            if (!this.source.exists()) {
                throw new BuildException("src '" + this.source + "' doesn't exist.");
            }
            if (!this.source.canRead()) {
                throw new BuildException("src '" + this.source + "' cannot be read.");
            }
            expandFile(FILE_UTILS, this.source, this.dest);
        }
        for (Resource resource : this.resources) {
            if (!resource.isExists()) {
                log("Skipping '" + resource.getName() + "' because it doesn't exist.");
            } else {
                FileProvider fileProvider = (FileProvider) resource.as(FileProvider.class);
                if (fileProvider != null) {
                    expandFile(FILE_UTILS, fileProvider.getFile(), this.dest);
                } else {
                    expandResource(resource, this.dest);
                }
            }
        }
    }

    protected void expandFile(FileUtils fileUtils, File file, File file2) {
        InputStream inputStream;
        log("Expanding: " + file + " into " + file2, 2);
        FileNameMapper mapper = getMapper();
        if (!file.exists()) {
            throw new BuildException("Unable to expand " + file + " as the file does not exist", getLocation());
        }
        try {
            ZipFile zipFile = new ZipFile(file, this.encoding, this.scanForUnicodeExtraFields);
            try {
                Enumeration<ZipEntry> entries = zipFile.getEntries();
                boolean z = true;
                while (entries.hasMoreElements()) {
                    ZipEntry zipEntryNextElement = entries.nextElement();
                    log("extracting " + zipEntryNextElement.getName(), 4);
                    try {
                        inputStream = zipFile.getInputStream(zipEntryNextElement);
                        try {
                            extractFile(fileUtils, file, file2, inputStream, zipEntryNextElement.getName(), new Date(zipEntryNextElement.getTime()), zipEntryNextElement.isDirectory(), mapper);
                            FileUtils.close(inputStream);
                            z = false;
                        } catch (Throwable th) {
                            th = th;
                            FileUtils.close(inputStream);
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        inputStream = null;
                    }
                }
                if (z && getFailOnEmptyArchive()) {
                    throw new BuildException("archive '%s' is empty", file);
                }
                log("expand complete", 3);
                zipFile.close();
            } catch (Throwable th3) {
                try {
                    zipFile.close();
                    throw th3;
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                    throw th3;
                }
            }
        } catch (IOException e) {
            throw new BuildException("Error while expanding " + file.getPath() + "\n" + e.toString(), e);
        }
    }

    protected void expandResource(Resource resource, File file) {
        throw new BuildException("only filesystem based resources are supported by this task.");
    }

    protected FileNameMapper getMapper() {
        Mapper mapper = this.mapperElement;
        if (mapper != null) {
            return mapper.getImplementation();
        }
        return new IdentityMapper();
    }

    protected void extractFile(FileUtils fileUtils, File file, File file2, InputStream inputStream, String str, Date date, boolean z, FileNameMapper fileNameMapper) throws IOException {
        boolean z2;
        String[] strArr;
        char c;
        boolean z3;
        String strSubstring = str;
        boolean zIsEmpty = str.isEmpty();
        char c2 = FastIgnoreRule.PATH_SEPARATOR;
        boolean z4 = !zIsEmpty && (strSubstring.charAt(0) == File.separatorChar || strSubstring.charAt(0) == '/' || strSubstring.charAt(0) == '\\');
        if (this.stripAbsolutePathSpec && z4) {
            log("stripped absolute path spec from " + strSubstring, 3);
            strSubstring = strSubstring.substring(1);
        }
        boolean z5 = Boolean.TRUE == getAllowFilesToEscapeDest() || (getAllowFilesToEscapeDest() == null && !this.stripAbsolutePathSpec && z4);
        List<PatternSet> list = this.patternsets;
        if (list != null && !list.isEmpty()) {
            String strReplace = strSubstring.replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar).replace('\\', File.separatorChar);
            HashSet hashSet = new HashSet();
            HashSet hashSet2 = new HashSet();
            for (PatternSet patternSet : this.patternsets) {
                String[] includePatterns = patternSet.getIncludePatterns(getProject());
                if (includePatterns == null || includePatterns.length == 0) {
                    includePatterns = new String[]{SelectorUtils.DEEP_TREE_MATCH};
                }
                int length = includePatterns.length;
                int i = 0;
                while (i < length) {
                    int i2 = length;
                    String[] strArr2 = includePatterns;
                    String strReplace2 = includePatterns[i].replace(c2, File.separatorChar).replace('\\', File.separatorChar);
                    if (strReplace2.endsWith(File.separator)) {
                        strReplace2 = strReplace2 + SelectorUtils.DEEP_TREE_MATCH;
                    }
                    hashSet.add(strReplace2);
                    i++;
                    length = i2;
                    includePatterns = strArr2;
                    c2 = FastIgnoreRule.PATH_SEPARATOR;
                }
                String[] excludePatterns = patternSet.getExcludePatterns(getProject());
                if (excludePatterns != null) {
                    int length2 = excludePatterns.length;
                    int i3 = 0;
                    while (i3 < length2) {
                        String[] strArr3 = excludePatterns;
                        String strReplace3 = excludePatterns[i3].replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar).replace('\\', File.separatorChar);
                        if (strReplace3.endsWith(File.separator)) {
                            strReplace3 = strReplace3 + SelectorUtils.DEEP_TREE_MATCH;
                        }
                        hashSet2.add(strReplace3);
                        i3++;
                        excludePatterns = strArr3;
                    }
                }
                c2 = FastIgnoreRule.PATH_SEPARATOR;
            }
            Iterator it = hashSet.iterator();
            while (true) {
                if (it.hasNext()) {
                    if (SelectorUtils.matchPath((String) it.next(), strReplace)) {
                        z3 = true;
                        break;
                    }
                } else {
                    z3 = false;
                    break;
                }
            }
            Iterator it2 = hashSet2.iterator();
            while (it2.hasNext()) {
                if (SelectorUtils.matchPath((String) it2.next(), strReplace)) {
                    z3 = false;
                    break;
                }
            }
            if (!z3) {
                log("skipping " + strSubstring + " as it is excluded or not included.", 3);
                return;
            }
        }
        String[] strArrMapFileName = fileNameMapper.mapFileName(strSubstring);
        if (strArrMapFileName == null || strArrMapFileName.length == 0) {
            z2 = true;
            c = 0;
            strArr = new String[]{strSubstring};
        } else {
            strArr = strArrMapFileName;
            z2 = true;
            c = 0;
        }
        File fileResolveFile = fileUtils.resolveFile(file2, strArr[c]);
        if (!z5 && !fileUtils.isLeadingPath(file2, fileResolveFile, z2)) {
            log("skipping " + strSubstring + " as its target " + fileResolveFile.getCanonicalPath() + " is outside of " + file2.getCanonicalPath() + BranchConfig.LOCAL_REPOSITORY, 3);
            return;
        }
        try {
            if (!this.overwrite && fileResolveFile.exists() && fileResolveFile.lastModified() >= date.getTime()) {
                log("Skipping " + fileResolveFile + " as it is up-to-date", 4);
                return;
            }
            log("expanding " + strSubstring + " to " + fileResolveFile, 3);
            File parentFile = fileResolveFile.getParentFile();
            if (parentFile != null) {
                parentFile.mkdirs();
            }
            if (z) {
                fileResolveFile.mkdirs();
            } else {
                byte[] bArr = new byte[1024];
                OutputStream outputStreamNewOutputStream = Files.newOutputStream(fileResolveFile.toPath(), new OpenOption[0]);
                while (true) {
                    try {
                        int i4 = inputStream.read(bArr);
                        if (i4 < 0) {
                            break;
                        } else {
                            outputStreamNewOutputStream.write(bArr, 0, i4);
                        }
                    } catch (Throwable th) {
                        if (outputStreamNewOutputStream == null) {
                            throw th;
                        }
                        try {
                            outputStreamNewOutputStream.close();
                            throw th;
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                            throw th;
                        }
                    }
                    log("Unable to expand to file " + fileResolveFile.getPath(), e, 1);
                }
                if (outputStreamNewOutputStream != null) {
                    outputStreamNewOutputStream.close();
                }
            }
            fileUtils.setFileLastModified(fileResolveFile, date.getTime());
        } catch (FileNotFoundException e) {
            log("Unable to expand to file " + fileResolveFile.getPath(), e, 1);
        }
    }

    public void setDest(File file) {
        this.dest = file;
    }

    public void setSrc(File file) {
        this.source = file;
    }

    public void setOverwrite(boolean z) {
        this.overwrite = z;
    }

    public void addPatternset(PatternSet patternSet) {
        this.patternsets.add(patternSet);
    }

    public void addFileset(FileSet fileSet) {
        add(fileSet);
    }

    public void add(ResourceCollection resourceCollection) {
        this.resourcesSpecified = true;
        this.resources.add(resourceCollection);
    }

    public Mapper createMapper() throws BuildException {
        if (this.mapperElement != null) {
            throw new BuildException(ERROR_MULTIPLE_MAPPERS, getLocation());
        }
        Mapper mapper = new Mapper(getProject());
        this.mapperElement = mapper;
        return mapper;
    }

    public void add(FileNameMapper fileNameMapper) {
        createMapper().add(fileNameMapper);
    }

    public void setEncoding(String str) {
        internalSetEncoding(str);
    }

    protected void internalSetEncoding(String str) {
        if (NATIVE_ENCODING.equals(str)) {
            str = null;
        }
        this.encoding = str;
    }

    public String getEncoding() {
        return this.encoding;
    }

    public void setStripAbsolutePathSpec(boolean z) {
        this.stripAbsolutePathSpec = z;
    }

    public void setScanForUnicodeExtraFields(boolean z) {
        internalSetScanForUnicodeExtraFields(z);
    }

    protected void internalSetScanForUnicodeExtraFields(boolean z) {
        this.scanForUnicodeExtraFields = z;
    }

    public boolean getScanForUnicodeExtraFields() {
        return this.scanForUnicodeExtraFields;
    }

    public void setAllowFilesToEscapeDest(boolean z) {
        this.allowFilesToEscapeDest = Boolean.valueOf(z);
    }

    public Boolean getAllowFilesToEscapeDest() {
        return this.allowFilesToEscapeDest;
    }
}
