package org.apache.tools.ant.taskdefs;

import com.umeng.analytics.pro.bh;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.Vector;
import java.util.function.Function;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.FilterChain;
import org.apache.tools.ant.types.FilterSet;
import org.apache.tools.ant.types.FilterSetCollection;
import org.apache.tools.ant.types.Mapper;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.ResourceFactory;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.util.FileNameMapper;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.FlatFileNameMapper;
import org.apache.tools.ant.util.IdentityMapper;
import org.apache.tools.ant.util.LinkedHashtable;
import org.apache.tools.ant.util.ResourceUtils;
import org.apache.tools.ant.util.SourceFileScanner;
import org.apache.tools.ant.util.StringUtils;

/* JADX INFO: loaded from: classes2.dex */
public class Copy extends Task {
    private static final String MSG_WHEN_COPYING_EMPTY_RC_TO_FILE = "Cannot perform operation from directory to file.";
    protected Hashtable<File, File> completeDirMap;
    protected Hashtable<String, String[]> dirCopyMap;
    private boolean enableMultipleMappings;
    protected boolean failonerror;
    protected Hashtable<String, String[]> fileCopyMap;
    protected FileUtils fileUtils;
    protected Vector<ResourceCollection> filesets;
    private final Vector<FilterChain> filterChains;
    private final Vector<FilterSet> filterSets;
    protected boolean filtering;
    protected boolean flatten;
    private boolean force;
    protected boolean forceOverwrite;
    private long granularity;
    protected boolean includeEmpty;
    private String inputEncoding;
    protected Mapper mapperElement;
    private String outputEncoding;
    protected boolean preserveLastModified;
    private boolean quiet;
    protected Vector<ResourceCollection> rcs;
    private Resource singleResource;
    protected int verbosity;

    @Deprecated
    static final String LINE_SEPARATOR = StringUtils.LINE_SEP;
    static final File NULL_FILE_PLACEHOLDER = new File("/NULL_FILE");
    protected File file = null;
    protected File destFile = null;
    protected File destDir = null;

    public Copy() {
        Vector<ResourceCollection> vector = new Vector<>();
        this.rcs = vector;
        this.filesets = vector;
        this.enableMultipleMappings = false;
        this.filtering = false;
        this.preserveLastModified = false;
        this.forceOverwrite = false;
        this.flatten = false;
        this.verbosity = 3;
        this.includeEmpty = true;
        this.failonerror = true;
        this.fileCopyMap = new LinkedHashtable();
        this.dirCopyMap = new LinkedHashtable();
        this.completeDirMap = new LinkedHashtable();
        this.mapperElement = null;
        this.filterChains = new Vector<>();
        this.filterSets = new Vector<>();
        this.inputEncoding = null;
        this.outputEncoding = null;
        this.granularity = 0L;
        this.force = false;
        this.quiet = false;
        this.singleResource = null;
        FileUtils fileUtils = FileUtils.getFileUtils();
        this.fileUtils = fileUtils;
        this.granularity = fileUtils.getFileTimestampGranularity();
    }

    protected FileUtils getFileUtils() {
        return this.fileUtils;
    }

    public void setFile(File file) {
        this.file = file;
    }

    public void setTofile(File file) {
        this.destFile = file;
    }

    public void setTodir(File file) {
        this.destDir = file;
    }

    public FilterChain createFilterChain() {
        FilterChain filterChain = new FilterChain();
        this.filterChains.addElement(filterChain);
        return filterChain;
    }

    public FilterSet createFilterSet() {
        FilterSet filterSet = new FilterSet();
        this.filterSets.addElement(filterSet);
        return filterSet;
    }

    @Deprecated
    public void setPreserveLastModified(String str) {
        setPreserveLastModified(Project.toBoolean(str));
    }

    public void setPreserveLastModified(boolean z) {
        this.preserveLastModified = z;
    }

    public boolean getPreserveLastModified() {
        return this.preserveLastModified;
    }

    protected Vector<FilterSet> getFilterSets() {
        return this.filterSets;
    }

    protected Vector<FilterChain> getFilterChains() {
        return this.filterChains;
    }

    public void setFiltering(boolean z) {
        this.filtering = z;
    }

    public void setOverwrite(boolean z) {
        this.forceOverwrite = z;
    }

    public void setForce(boolean z) {
        this.force = z;
    }

    public boolean getForce() {
        return this.force;
    }

    public void setFlatten(boolean z) {
        this.flatten = z;
    }

    public void setVerbose(boolean z) {
        this.verbosity = z ? 2 : 3;
    }

    public void setIncludeEmptyDirs(boolean z) {
        this.includeEmpty = z;
    }

    public void setQuiet(boolean z) {
        this.quiet = z;
    }

    public void setEnableMultipleMappings(boolean z) {
        this.enableMultipleMappings = z;
    }

    public boolean isEnableMultipleMapping() {
        return this.enableMultipleMappings;
    }

    public void setFailOnError(boolean z) {
        this.failonerror = z;
    }

    public void addFileset(FileSet fileSet) {
        add(fileSet);
    }

    public void add(ResourceCollection resourceCollection) {
        this.rcs.add(resourceCollection);
    }

    public Mapper createMapper() throws BuildException {
        if (this.mapperElement != null) {
            throw new BuildException(Expand.ERROR_MULTIPLE_MAPPERS, getLocation());
        }
        Mapper mapper = new Mapper(getProject());
        this.mapperElement = mapper;
        return mapper;
    }

    public void add(FileNameMapper fileNameMapper) {
        createMapper().add(fileNameMapper);
    }

    public void setEncoding(String str) {
        this.inputEncoding = str;
        if (this.outputEncoding == null) {
            this.outputEncoding = str;
        }
    }

    public String getEncoding() {
        return this.inputEncoding;
    }

    public void setOutputEncoding(String str) {
        this.outputEncoding = str;
    }

    public String getOutputEncoding() {
        return this.outputEncoding;
    }

    public void setGranularity(long j) {
        this.granularity = j;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        File file = this.file;
        File file2 = this.destFile;
        File file3 = this.destDir;
        int i = 0;
        ResourceCollection resourceCollectionElementAt = (file == null && file2 != null && this.rcs.size() == 1) ? this.rcs.elementAt(0) : null;
        try {
            try {
                validateAttributes();
                copySingleFile();
                HashMap map = new HashMap();
                HashMap map2 = new HashMap();
                HashSet hashSet = new HashSet();
                ArrayList arrayList = new ArrayList();
                for (ResourceCollection resourceCollection : this.rcs) {
                    if ((resourceCollection instanceof FileSet) && resourceCollection.isFilesystemOnly()) {
                        FileSet fileSet = (FileSet) resourceCollection;
                        try {
                            DirectoryScanner directoryScanner = fileSet.getDirectoryScanner(getProject());
                            File dir = fileSet.getDir(getProject());
                            if (!this.flatten && this.mapperElement == null && directoryScanner.isEverythingIncluded() && !fileSet.hasPatterns()) {
                                this.completeDirMap.put(dir, this.destDir);
                            }
                            add(dir, directoryScanner.getIncludedFiles(), map);
                            add(dir, directoryScanner.getIncludedDirectories(), map2);
                            hashSet.add(dir);
                            i = 0;
                        } catch (BuildException e) {
                            if (this.failonerror || !getMessage(e).endsWith(DirectoryScanner.DOES_NOT_EXIST_POSTFIX)) {
                                throw e;
                            }
                            if (!this.quiet) {
                                log("Warning: " + getMessage(e), i);
                            }
                        }
                    } else {
                        if (!resourceCollection.isFilesystemOnly() && !supportsNonFileResources()) {
                            throw new BuildException("Only FileSystem resources are supported.");
                        }
                        for (Resource resource : resourceCollection) {
                            if (!resource.isExists()) {
                                String str = "Warning: Could not find resource " + resource.toLongString() + " to copy.";
                                if (!this.failonerror) {
                                    if (!this.quiet) {
                                        log(str, i);
                                    }
                                } else {
                                    throw new BuildException(str);
                                }
                            } else {
                                File file4 = NULL_FILE_PLACEHOLDER;
                                String name = resource.getName();
                                FileProvider fileProvider = (FileProvider) resource.as(FileProvider.class);
                                if (fileProvider != null) {
                                    FileResource fileResourceAsFileResource = ResourceUtils.asFileResource(fileProvider);
                                    File keyFile = getKeyFile(fileResourceAsFileResource.getBaseDir());
                                    if (fileResourceAsFileResource.getBaseDir() == null) {
                                        name = fileResourceAsFileResource.getFile().getAbsolutePath();
                                    }
                                    file4 = keyFile;
                                }
                                if (resource.isDirectory() || fileProvider != null) {
                                    add(file4, name, resource.isDirectory() ? map2 : map);
                                    hashSet.add(file4);
                                } else {
                                    arrayList.add(resource);
                                }
                                i = 0;
                            }
                        }
                        i = 0;
                    }
                }
                iterateOverBaseDirs(hashSet, map2, map);
                try {
                    doFileOperations();
                } catch (BuildException e2) {
                    if (!this.failonerror) {
                        if (!this.quiet) {
                            log("Warning: " + getMessage(e2), 0);
                        }
                    } else {
                        throw e2;
                    }
                }
                if (!arrayList.isEmpty() || this.singleResource != null) {
                    Map<Resource, String[]> mapScan = scan((Resource[]) arrayList.toArray(new Resource[0]), this.destDir);
                    Resource resource2 = this.singleResource;
                    if (resource2 != null) {
                        mapScan.put(resource2, new String[]{this.destFile.getAbsolutePath()});
                    }
                    try {
                        doResourceOperations(mapScan);
                    } catch (BuildException e3) {
                        if (!this.failonerror) {
                            if (!this.quiet) {
                                log("Warning: " + getMessage(e3), 0);
                            }
                        } else {
                            throw e3;
                        }
                    }
                }
                this.singleResource = null;
                this.file = file;
                this.destFile = file2;
                this.destDir = file3;
                if (resourceCollectionElementAt != null) {
                    this.rcs.insertElementAt(resourceCollectionElementAt, 0);
                }
                this.fileCopyMap.clear();
                this.dirCopyMap.clear();
                this.completeDirMap.clear();
            } catch (BuildException e4) {
                if (this.failonerror || !getMessage(e4).equals(MSG_WHEN_COPYING_EMPTY_RC_TO_FILE)) {
                    throw e4;
                }
                log("Warning: " + getMessage(e4), 0);
                this.singleResource = null;
                this.file = file;
                this.destFile = file2;
                this.destDir = file3;
                if (resourceCollectionElementAt != null) {
                    this.rcs.insertElementAt(resourceCollectionElementAt, 0);
                }
                this.fileCopyMap.clear();
                this.dirCopyMap.clear();
                this.completeDirMap.clear();
            }
        } catch (Throwable th) {
            this.singleResource = null;
            this.file = file;
            this.destFile = file2;
            this.destDir = file3;
            if (resourceCollectionElementAt != null) {
                this.rcs.insertElementAt(resourceCollectionElementAt, 0);
            }
            this.fileCopyMap.clear();
            this.dirCopyMap.clear();
            this.completeDirMap.clear();
            throw th;
        }
    }

    private void copySingleFile() {
        File file = this.file;
        if (file != null) {
            if (file.exists()) {
                if (this.destFile == null) {
                    this.destFile = new File(this.destDir, this.file.getName());
                }
                if (this.forceOverwrite || !this.destFile.exists() || this.file.lastModified() - this.granularity > this.destFile.lastModified()) {
                    this.fileCopyMap.put(this.file.getAbsolutePath(), new String[]{this.destFile.getAbsolutePath()});
                    return;
                } else {
                    log(this.file + " omitted as " + this.destFile + " is up to date.", 3);
                    return;
                }
            }
            String str = "Warning: Could not find file " + this.file.getAbsolutePath() + " to copy.";
            if (!this.failonerror) {
                if (this.quiet) {
                    return;
                }
                log(str, 0);
                return;
            }
            throw new BuildException(str);
        }
    }

    private void iterateOverBaseDirs(Set<File> set, Map<File, List<String>> map, Map<File, List<String>> map2) {
        for (File file : set) {
            List<String> list = map2.get(file);
            List<String> list2 = map.get(file);
            String[] strArr = new String[0];
            if (list != null) {
                strArr = (String[]) list.toArray(strArr);
            }
            String[] strArr2 = new String[0];
            if (list2 != null) {
                strArr2 = (String[]) list2.toArray(strArr2);
            }
            if (file == NULL_FILE_PLACEHOLDER) {
                file = null;
            }
            scan(file, this.destDir, strArr, strArr2);
        }
    }

    protected void validateAttributes() throws BuildException {
        if (this.file == null && this.rcs.isEmpty()) {
            throw new BuildException("Specify at least one source--a file or a resource collection.");
        }
        File file = this.destFile;
        if (file != null && this.destDir != null) {
            throw new BuildException("Only one of tofile and todir may be set.");
        }
        if (file == null && this.destDir == null) {
            throw new BuildException("One of tofile or todir must be set.");
        }
        File file2 = this.file;
        if (file2 != null && file2.isDirectory()) {
            throw new BuildException("Use a resource collection to copy directories.");
        }
        if (this.destFile != null && !this.rcs.isEmpty()) {
            if (this.rcs.size() > 1) {
                throw new BuildException("Cannot concatenate multiple files into a single file.");
            }
            ResourceCollection resourceCollectionElementAt = this.rcs.elementAt(0);
            if (!resourceCollectionElementAt.isFilesystemOnly() && !supportsNonFileResources()) {
                throw new BuildException("Only FileSystem resources are supported.");
            }
            if (resourceCollectionElementAt.isEmpty()) {
                throw new BuildException(MSG_WHEN_COPYING_EMPTY_RC_TO_FILE);
            }
            if (resourceCollectionElementAt.size() == 1) {
                Resource next = resourceCollectionElementAt.iterator().next();
                FileProvider fileProvider = (FileProvider) next.as(FileProvider.class);
                if (this.file == null) {
                    if (fileProvider != null) {
                        this.file = fileProvider.getFile();
                    } else {
                        this.singleResource = next;
                    }
                    this.rcs.removeElementAt(0);
                } else {
                    throw new BuildException("Cannot concatenate multiple files into a single file.");
                }
            } else {
                throw new BuildException("Cannot concatenate multiple files into a single file.");
            }
        }
        File file3 = this.destFile;
        if (file3 != null) {
            this.destDir = file3.getParentFile();
        }
    }

    protected void scan(File file, File file2, String[] strArr, String[] strArr2) {
        FileNameMapper mapper = getMapper();
        buildMap(file, file2, strArr, mapper, this.fileCopyMap);
        if (this.includeEmpty) {
            buildMap(file, file2, strArr2, mapper, this.dirCopyMap);
        }
    }

    protected Map<Resource, String[]> scan(Resource[] resourceArr, File file) {
        return buildMap(resourceArr, file, getMapper());
    }

    protected void buildMap(File file, File file2, String[] strArr, FileNameMapper fileNameMapper, Hashtable<String, String[]> hashtable) {
        String[] strArrRestrict;
        if (this.forceOverwrite) {
            ArrayList arrayList = new ArrayList();
            for (String str : strArr) {
                if (fileNameMapper.mapFileName(str) != null) {
                    arrayList.add(str);
                }
            }
            strArrRestrict = (String[]) arrayList.toArray(new String[0]);
        } else {
            strArrRestrict = new SourceFileScanner(this).restrict(strArr, file, file2, fileNameMapper, this.granularity);
        }
        for (String str2 : strArrRestrict) {
            File file3 = new File(file, str2);
            String[] strArrMapFileName = fileNameMapper.mapFileName(str2);
            if (strArrMapFileName != null && strArrMapFileName.length != 0) {
                if (!this.enableMultipleMappings) {
                    hashtable.put(file3.getAbsolutePath(), new String[]{new File(file2, strArrMapFileName[0]).getAbsolutePath()});
                } else {
                    for (int i = 0; i < strArrMapFileName.length; i++) {
                        strArrMapFileName[i] = new File(file2, strArrMapFileName[i]).getAbsolutePath();
                    }
                    hashtable.put(file3.getAbsolutePath(), strArrMapFileName);
                }
            }
        }
    }

    protected Map<Resource, String[]> buildMap(Resource[] resourceArr, final File file, FileNameMapper fileNameMapper) {
        Resource[] resourceArrSelectOutOfDateSources;
        HashMap map = new HashMap();
        if (this.forceOverwrite) {
            ArrayList arrayList = new ArrayList();
            for (Resource resource : resourceArr) {
                if (fileNameMapper.mapFileName(resource.getName()) != null) {
                    arrayList.add(resource);
                }
            }
            resourceArrSelectOutOfDateSources = (Resource[]) arrayList.toArray(new Resource[0]);
        } else {
            resourceArrSelectOutOfDateSources = ResourceUtils.selectOutOfDateSources(this, resourceArr, fileNameMapper, new ResourceFactory() { // from class: org.apache.tools.ant.taskdefs.Copy$$ExternalSyntheticLambda0
                @Override // org.apache.tools.ant.types.ResourceFactory
                public final Resource getResource(String str) {
                    return Copy.lambda$buildMap$0(file, str);
                }
            }, this.granularity);
        }
        for (Resource resource2 : resourceArrSelectOutOfDateSources) {
            String[] strArrMapFileName = fileNameMapper.mapFileName(resource2.getName());
            if (strArrMapFileName == null || strArrMapFileName.length == 0) {
                throw new BuildException("Can't copy a resource without a name if the mapper doesn't provide one.");
            }
            if (this.enableMultipleMappings) {
                for (int i = 0; i < strArrMapFileName.length; i++) {
                    strArrMapFileName[i] = new File(file, strArrMapFileName[i]).getAbsolutePath();
                }
                map.put(resource2, strArrMapFileName);
            } else {
                map.put(resource2, new String[]{new File(file, strArrMapFileName[0]).getAbsolutePath()});
            }
        }
        return map;
    }

    static /* synthetic */ Resource lambda$buildMap$0(File file, String str) {
        return new FileResource(file, str);
    }

    /* JADX WARN: Code duplicated, block: B:45:0x016d  */
    /* JADX WARN: Code duplicated, block: B:85:0x017a A[SYNTHETIC] */
    protected void doFileOperations() {
        String str;
        Iterator<Map.Entry<String, String[]>> it;
        String str2;
        if (!this.fileCopyMap.isEmpty()) {
            String str3 = "Copying ";
            log("Copying " + this.fileCopyMap.size() + " file" + (this.fileCopyMap.size() == 1 ? "" : bh.aE) + " to " + this.destDir.getAbsolutePath());
            Iterator<Map.Entry<String, String[]>> it2 = this.fileCopyMap.entrySet().iterator();
            while (it2.hasNext()) {
                Map.Entry<String, String[]> next = it2.next();
                String key = next.getKey();
                String[] value = next.getValue();
                int length = value.length;
                int i = 0;
                while (i < length) {
                    String str4 = value[i];
                    if (key.equals(str4)) {
                        log("Skipping self-copy of " + key, this.verbosity);
                        str = str3;
                        it = it2;
                    } else {
                        try {
                            log(str3 + key + " to " + str4, this.verbosity);
                            FilterSetCollection filterSetCollection = new FilterSetCollection();
                            if (this.filtering) {
                                filterSetCollection.addFilterSet(getProject().getGlobalFilterSet());
                            }
                            Iterator<FilterSet> it3 = this.filterSets.iterator();
                            while (it3.hasNext()) {
                                filterSetCollection.addFilterSet(it3.next());
                            }
                            str = str3;
                            try {
                                it = it2;
                                try {
                                    this.fileUtils.copyFile(new File(key), new File(str4), filterSetCollection, this.filterChains, this.forceOverwrite, this.preserveLastModified, false, this.inputEncoding, this.outputEncoding, getProject(), getForce());
                                } catch (IOException e) {
                                    e = e;
                                    str2 = "Failed to copy " + key + " to " + str4 + " due to " + getDueTo(e);
                                    File file = new File(str4);
                                    if (!(e instanceof ResourceUtils.ReadOnlyTargetFileException)) {
                                        str2 = str2 + " and I couldn't delete the corrupt " + str4;
                                    }
                                    if (!this.failonerror) {
                                        throw new BuildException(str2, e, getLocation());
                                    }
                                    log(str2, 0);
                                }
                            } catch (IOException e2) {
                                e = e2;
                                it = it2;
                                str2 = "Failed to copy " + key + " to " + str4 + " due to " + getDueTo(e);
                                File file2 = new File(str4);
                                if (!(e instanceof ResourceUtils.ReadOnlyTargetFileException) && file2.exists() && !file2.delete()) {
                                    str2 = str2 + " and I couldn't delete the corrupt " + str4;
                                }
                                if (!this.failonerror) {
                                    throw new BuildException(str2, e, getLocation());
                                }
                                log(str2, 0);
                                i++;
                                str3 = str;
                                it2 = it;
                            }
                        } catch (IOException e3) {
                            e = e3;
                            str = str3;
                        }
                    }
                    i++;
                    str3 = str;
                    it2 = it;
                }
            }
        }
        if (this.includeEmpty) {
            int i2 = 0;
            for (String[] strArr : this.dirCopyMap.values()) {
                int i3 = i2;
                for (String str5 : strArr) {
                    File file3 = new File(str5);
                    if (!file3.exists()) {
                        if (file3.mkdirs() || file3.isDirectory()) {
                            i3++;
                        } else {
                            log("Unable to create directory " + file3.getAbsolutePath(), 0);
                        }
                    }
                }
                i2 = i3;
            }
            if (i2 > 0) {
                log("Copied " + this.dirCopyMap.size() + " empty director" + (this.dirCopyMap.size() == 1 ? "y" : "ies") + " to " + i2 + " empty director" + (i2 != 1 ? "ies" : "y") + " under " + this.destDir.getAbsolutePath());
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:43:0x0156  */
    /* JADX WARN: Code duplicated, block: B:55:0x0165 A[SYNTHETIC] */
    protected void doResourceOperations(Map<Resource, String[]> map) {
        int i;
        int i2;
        String[] strArr;
        String str;
        boolean z;
        if (map.isEmpty()) {
            return;
        }
        String str2 = "Copying ";
        log("Copying " + map.size() + " resource" + (map.size() == 1 ? "" : bh.aE) + " to " + this.destDir.getAbsolutePath());
        for (Map.Entry<Resource, String[]> entry : map.entrySet()) {
            Resource key = entry.getKey();
            String[] value = entry.getValue();
            int length = value.length;
            int i3 = 0;
            while (i3 < length) {
                String str3 = value[i3];
                try {
                    log(str2 + key + " to " + str3, this.verbosity);
                    FilterSetCollection filterSetCollection = new FilterSetCollection();
                    if (this.filtering) {
                        filterSetCollection.addFilterSet(getProject().getGlobalFilterSet());
                    }
                    Iterator<FilterSet> it = this.filterSets.iterator();
                    while (it.hasNext()) {
                        filterSetCollection.addFilterSet(it.next());
                    }
                    int i4 = i3;
                    try {
                        str2 = str2;
                        str3 = str3;
                        i = i4;
                        i2 = length;
                        strArr = value;
                        try {
                            ResourceUtils.copyResource(key, new FileResource(this.destDir, str3), filterSetCollection, this.filterChains, this.forceOverwrite, this.preserveLastModified, false, this.inputEncoding, this.outputEncoding, getProject(), getForce());
                            z = false;
                        } catch (IOException e) {
                            e = e;
                            str = "Failed to copy " + key + " to " + str3 + " due to " + getDueTo(e);
                            File file = new File(str3);
                            if (!(e instanceof ResourceUtils.ReadOnlyTargetFileException)) {
                                str = str + " and I couldn't delete the corrupt " + str3;
                            }
                            if (!this.failonerror) {
                                throw new BuildException(str, e, getLocation());
                            }
                            z = false;
                            log(str, 0);
                        }
                    } catch (IOException e2) {
                        e = e2;
                        i = i4;
                        i2 = length;
                        strArr = value;
                        str = "Failed to copy " + key + " to " + str3 + " due to " + getDueTo(e);
                        File file2 = new File(str3);
                        if (!(e instanceof ResourceUtils.ReadOnlyTargetFileException) && file2.exists() && !file2.delete()) {
                            str = str + " and I couldn't delete the corrupt " + str3;
                        }
                        if (!this.failonerror) {
                            throw new BuildException(str, e, getLocation());
                        }
                        z = false;
                        log(str, 0);
                        i3 = i + 1;
                        length = i2;
                        str2 = str2;
                        value = strArr;
                    }
                } catch (IOException e3) {
                    e = e3;
                    i = i3;
                }
                i3 = i + 1;
                length = i2;
                str2 = str2;
                value = strArr;
            }
        }
    }

    protected boolean supportsNonFileResources() {
        return getClass().equals(Copy.class);
    }

    private static void add(File file, final String[] strArr, Map<File, List<String>> map) {
        if (strArr != null) {
            map.computeIfAbsent(getKeyFile(file), new Function() { // from class: org.apache.tools.ant.taskdefs.Copy$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return Copy.lambda$add$1(strArr, (File) obj);
                }
            }).addAll(Arrays.asList(strArr));
        }
    }

    static /* synthetic */ List lambda$add$1(String[] strArr, File file) {
        return new ArrayList(strArr.length);
    }

    private static void add(File file, String str, Map<File, List<String>> map) {
        if (str != null) {
            add(file, new String[]{str}, map);
        }
    }

    private static File getKeyFile(File file) {
        return file == null ? NULL_FILE_PLACEHOLDER : file;
    }

    private FileNameMapper getMapper() {
        Mapper mapper = this.mapperElement;
        if (mapper != null) {
            return mapper.getImplementation();
        }
        if (this.flatten) {
            return new FlatFileNameMapper();
        }
        return new IdentityMapper();
    }

    private String getMessage(Exception exc) {
        return exc.getMessage() == null ? exc.toString() : exc.getMessage();
    }

    private String getDueTo(Exception exc) {
        boolean z = exc.getClass() == IOException.class;
        StringBuilder sb = new StringBuilder();
        if (!z || exc.getMessage() == null) {
            sb.append(exc.getClass().getName());
        }
        if (exc.getMessage() != null) {
            if (!z) {
                sb.append(org.apache.commons.lang3.StringUtils.SPACE);
            }
            sb.append(exc.getMessage());
        }
        if (exc.getClass().getName().contains("MalformedInput")) {
            Object[] objArr = new Object[1];
            String defaultEncoding = this.inputEncoding;
            if (defaultEncoding == null) {
                defaultEncoding = this.fileUtils.getDefaultEncoding();
            }
            objArr[0] = defaultEncoding;
            sb.append(String.format("%nThis is normally due to the input file containing invalid%nbytes for the character encoding used : %s%n", objArr));
        }
        return sb.toString();
    }
}
