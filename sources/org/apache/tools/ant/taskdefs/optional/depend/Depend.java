package org.apache.tools.ant.taskdefs.optional.depend;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Stream;
import org.apache.commons.lang3.ClassUtils;
import org.apache.tools.ant.AntClassLoader;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.taskdefs.ImportTask$$ExternalSyntheticLambda0;
import org.apache.tools.ant.taskdefs.MatchingTask;
import org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.util.FileUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class Depend extends MatchingTask {
    private static final String CACHE_FILE_NAME = "dependencies.txt";
    private static final String CLASSNAME_PREPEND = "||:";
    private static final int ONE_SECOND = 1000;
    private Map<String, Map<String, ClassFileInfo>> affectedClassMap;
    private File cache;
    private Map<String, ClassFileInfo> classFileInfoMap;
    private Map<String, Set<File>> classpathDependencies;
    private Path dependClasspath;
    private Path destPath;
    private Map<String, String> outOfDateClasses;
    private Path srcPath;
    private boolean closure = false;
    private boolean warnOnRmiStubs = true;
    private boolean dump = false;

    /* JADX INFO: Access modifiers changed from: private */
    static class ClassFileInfo {
        private File absoluteFile;
        private String className;
        private boolean isUserWarned;
        private File sourceFile;

        private ClassFileInfo() {
            this.isUserWarned = false;
        }
    }

    public void setClasspath(Path path) {
        Path path2 = this.dependClasspath;
        if (path2 == null) {
            this.dependClasspath = path;
        } else {
            path2.append(path);
        }
    }

    public Path getClasspath() {
        return this.dependClasspath;
    }

    public Path createClasspath() {
        if (this.dependClasspath == null) {
            this.dependClasspath = new Path(getProject());
        }
        return this.dependClasspath.createPath();
    }

    public void setClasspathRef(Reference reference) {
        createClasspath().setRefid(reference);
    }

    public void setWarnOnRmiStubs(boolean z) {
        this.warnOnRmiStubs = z;
    }

    private Map<String, List<String>> readCachedDependencies(File file) throws IOException {
        HashMap map = new HashMap();
        BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
        List list = null;
        while (true) {
            try {
                String line = bufferedReader.readLine();
                if (line != null) {
                    if (line.startsWith(CLASSNAME_PREPEND)) {
                        list = (List) map.computeIfAbsent(line.substring(3), new Function() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda1
                            @Override // java.util.function.Function
                            public final Object apply(Object obj) {
                                return Depend.lambda$readCachedDependencies$0((String) obj);
                            }
                        });
                    } else if (list != null) {
                        list.add(line);
                    }
                } else {
                    bufferedReader.close();
                    return map;
                }
            } catch (Throwable th) {
                try {
                    bufferedReader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
    }

    static /* synthetic */ List lambda$readCachedDependencies$0(String str) {
        return new ArrayList();
    }

    private void writeCachedDependencies(Map<String, List<String>> map) throws IOException {
        File file = this.cache;
        if (file != null) {
            file.mkdirs();
            BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(new File(this.cache, CACHE_FILE_NAME)));
            try {
                for (Map.Entry<String, List<String>> entry : map.entrySet()) {
                    bufferedWriter.write(String.format("%s%s%n", CLASSNAME_PREPEND, entry.getKey()));
                    Iterator<String> it = entry.getValue().iterator();
                    while (it.hasNext()) {
                        bufferedWriter.write(it.next());
                        bufferedWriter.newLine();
                    }
                }
                bufferedWriter.close();
            } catch (Throwable th) {
                try {
                    bufferedWriter.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
    }

    private Path getCheckClassPath() {
        final Path path = null;
        if (this.dependClasspath == null) {
            return null;
        }
        final LinkedHashSet linkedHashSet = new LinkedHashSet();
        Path path2 = this.dependClasspath;
        Objects.requireNonNull(linkedHashSet);
        path2.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda4
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                linkedHashSet.add((Resource) obj);
            }
        });
        Path path3 = this.destPath;
        Objects.requireNonNull(linkedHashSet);
        path3.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda5
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                linkedHashSet.remove((Resource) obj);
            }
        });
        if (!linkedHashSet.isEmpty()) {
            path = new Path(getProject());
            Objects.requireNonNull(path);
            linkedHashSet.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda6
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    path.add((Resource) obj);
                }
            });
        }
        log("Classpath without dest dir is " + path, 4);
        return path;
    }

    private void determineDependencies() throws IOException {
        long jLastModified;
        boolean zExists;
        Object file;
        this.affectedClassMap = new HashMap();
        this.classFileInfoMap = new HashMap();
        Map<String, List<String>> map = new HashMap<>();
        if (this.cache != null) {
            File file2 = new File(this.cache, CACHE_FILE_NAME);
            zExists = file2.exists();
            jLastModified = file2.lastModified();
            if (zExists) {
                map = readCachedDependencies(file2);
            }
        } else {
            jLastModified = Long.MAX_VALUE;
            zExists = true;
        }
        Iterator<ClassFileInfo> it = getClassFiles().iterator();
        boolean z = false;
        while (true) {
            List<String> list = null;
            if (!it.hasNext()) {
                break;
            }
            final ClassFileInfo next = it.next();
            log("Adding class info for " + next.className, 4);
            this.classFileInfoMap.put(next.className, next);
            if (this.cache != null && zExists && jLastModified > next.absoluteFile.lastModified()) {
                list = map.get(next.className);
            }
            if (list == null) {
                AntAnalyzer antAnalyzer = new AntAnalyzer();
                antAnalyzer.addRootClass(next.className);
                antAnalyzer.addClassPath(this.destPath);
                antAnalyzer.setClosure(false);
                list = Collections.list(antAnalyzer.getClassDependencies());
                list.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda2
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        this.f$0.m2106lambda$determineDependencies$1$orgapachetoolsanttaskdefsoptionaldependDepend(next, (String) obj);
                    }
                });
                map.put(next.className, list);
                z = true;
            }
            for (String str : list) {
                this.affectedClassMap.computeIfAbsent(str, new Function() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda3
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return Depend.lambda$determineDependencies$2((String) obj);
                    }
                }).put(next.className, next);
                log(str + " affects " + next.className, 4);
            }
        }
        this.classpathDependencies = null;
        Path checkClassPath = getCheckClassPath();
        if (checkClassPath != null) {
            this.classpathDependencies = new HashMap();
            AntClassLoader antClassLoaderCreateClassLoader = getProject().createClassLoader(checkClassPath);
            try {
                HashMap map2 = new HashMap();
                Object obj = new Object();
                for (Map.Entry<String, List<String>> entry : map.entrySet()) {
                    String key = entry.getKey();
                    log("Determining classpath dependencies for " + key, 4);
                    List<String> value = entry.getValue();
                    HashSet hashSet = new HashSet();
                    this.classpathDependencies.put(key, hashSet);
                    for (String str2 : value) {
                        log("Looking for " + str2, 4);
                        Object obj2 = map2.get(str2);
                        if (obj2 == null) {
                            if (!str2.startsWith("java.") && !str2.startsWith("javax.")) {
                                URL resource = antClassLoaderCreateClassLoader.getResource(str2.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR) + ".class");
                                log("URL is " + resource, 4);
                                if (resource != null) {
                                    if ("jar".equals(resource.getProtocol())) {
                                        String file3 = resource.getFile();
                                        String strSubstring = file3.substring(0, file3.indexOf(33));
                                        if (strSubstring.startsWith("file:")) {
                                            file = new File(FileUtils.getFileUtils().fromURI(strSubstring));
                                        } else {
                                            throw new IOException("Bizarre nested path in jar: protocol: " + strSubstring);
                                        }
                                    } else {
                                        file = "file".equals(resource.getProtocol()) ? new File(FileUtils.getFileUtils().fromURI(resource.toExternalForm())) : obj;
                                    }
                                    log("Class " + key + " depends on " + file + " due to " + str2, 4);
                                } else {
                                    file = obj;
                                }
                                obj2 = file;
                            } else {
                                log("Ignoring base classlib dependency " + str2, 4);
                                obj2 = obj;
                            }
                            map2.put(str2, obj2);
                        }
                        if (obj2 != obj) {
                            File file4 = (File) obj2;
                            log("Adding a classpath dependency on " + file4, 4);
                            hashSet.add(file4);
                        }
                    }
                }
                if (antClassLoaderCreateClassLoader != null) {
                    antClassLoaderCreateClassLoader.close();
                }
            } catch (Throwable th) {
                if (antClassLoaderCreateClassLoader != null) {
                    try {
                        antClassLoaderCreateClassLoader.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } else {
            log("No classpath to check", 4);
        }
        if (this.cache == null || !z) {
            return;
        }
        writeCachedDependencies(map);
    }

    /* JADX INFO: renamed from: lambda$determineDependencies$1$org-apache-tools-ant-taskdefs-optional-depend-Depend, reason: not valid java name */
    /* synthetic */ void m2106lambda$determineDependencies$1$orgapachetoolsanttaskdefsoptionaldependDepend(ClassFileInfo classFileInfo, String str) {
        log("Class " + classFileInfo.className + " depends on " + str, 4);
    }

    static /* synthetic */ Map lambda$determineDependencies$2(String str) {
        return new HashMap();
    }

    private int deleteAllAffectedFiles() {
        int iDeleteAffectedFiles = 0;
        for (String str : this.outOfDateClasses.keySet()) {
            iDeleteAffectedFiles += deleteAffectedFiles(str);
            ClassFileInfo classFileInfo = this.classFileInfoMap.get(str);
            if (classFileInfo != null && classFileInfo.absoluteFile.exists()) {
                if (classFileInfo.sourceFile != null) {
                    classFileInfo.absoluteFile.delete();
                    iDeleteAffectedFiles++;
                } else {
                    warnOutOfDateButNotDeleted(classFileInfo, str, str);
                }
            }
        }
        return iDeleteAffectedFiles;
    }

    private int deleteAffectedFiles(String str) {
        int iDeleteAffectedFiles;
        Map<String, ClassFileInfo> map = this.affectedClassMap.get(str);
        if (map == null) {
            return 0;
        }
        int i = 0;
        for (Map.Entry<String, ClassFileInfo> entry : map.entrySet()) {
            String key = entry.getKey();
            ClassFileInfo value = entry.getValue();
            if (value.absoluteFile.exists()) {
                if (value.sourceFile != null) {
                    log("Deleting file " + value.absoluteFile.getPath() + " since " + str + " out of date", 3);
                    value.absoluteFile.delete();
                    i++;
                    if (this.closure) {
                        iDeleteAffectedFiles = deleteAffectedFiles(key);
                    } else if (key.contains("$")) {
                        String strSubstring = key.substring(0, key.indexOf("$"));
                        log("Top level class = " + strSubstring, 3);
                        ClassFileInfo classFileInfo = this.classFileInfoMap.get(strSubstring);
                        if (classFileInfo != null && classFileInfo.absoluteFile.exists()) {
                            log("Deleting file " + classFileInfo.absoluteFile.getPath() + " since one of its inner classes was removed", 3);
                            classFileInfo.absoluteFile.delete();
                            i++;
                            if (this.closure) {
                                iDeleteAffectedFiles = deleteAffectedFiles(strSubstring);
                            }
                        }
                    }
                    i += iDeleteAffectedFiles;
                } else {
                    warnOutOfDateButNotDeleted(value, key, str);
                }
            }
        }
        return i;
    }

    private void warnOutOfDateButNotDeleted(ClassFileInfo classFileInfo, String str, String str2) {
        if (classFileInfo.isUserWarned) {
            return;
        }
        log("The class " + str + " in file " + classFileInfo.absoluteFile.getPath() + " is out of date due to " + str2 + " but has not been deleted because its source file could not be determined", (this.warnOnRmiStubs || !isRmiStub(str, str2)) ? 1 : 3);
        classFileInfo.isUserWarned = true;
    }

    private boolean isRmiStub(String str, String str2) {
        return isStub(str, str2, DefaultRmicAdapter.RMI_STUB_SUFFIX) || isStub(str, str2, DefaultRmicAdapter.RMI_SKEL_SUFFIX) || isStub(str, str2, DefaultRmicAdapter.RMI_STUB_SUFFIX) || isStub(str, str2, DefaultRmicAdapter.RMI_SKEL_SUFFIX);
    }

    private boolean isStub(String str, String str2, String str3) {
        return (str2 + str3).equals(str);
    }

    private void dumpDependencies() {
        log("Reverse Dependency Dump for " + this.affectedClassMap.size() + " classes:", 4);
        this.affectedClassMap.forEach(new BiConsumer() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda7
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                this.f$0.m2109lambda$dumpDependencies$4$orgapachetoolsanttaskdefsoptionaldependDepend((String) obj, (Map) obj2);
            }
        });
        if (this.classpathDependencies != null) {
            log("Classpath file dependencies (Forward):", 4);
            this.classpathDependencies.forEach(new BiConsumer() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda8
                @Override // java.util.function.BiConsumer
                public final void accept(Object obj, Object obj2) {
                    this.f$0.m2111lambda$dumpDependencies$6$orgapachetoolsanttaskdefsoptionaldependDepend((String) obj, (Set) obj2);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$dumpDependencies$4$org-apache-tools-ant-taskdefs-optional-depend-Depend, reason: not valid java name */
    /* synthetic */ void m2109lambda$dumpDependencies$4$orgapachetoolsanttaskdefsoptionaldependDepend(String str, Map map) {
        log(" Class " + str + " affects:", 4);
        map.forEach(new BiConsumer() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda15
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                this.f$0.m2108lambda$dumpDependencies$3$orgapachetoolsanttaskdefsoptionaldependDepend((String) obj, (Depend.ClassFileInfo) obj2);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$dumpDependencies$3$org-apache-tools-ant-taskdefs-optional-depend-Depend, reason: not valid java name */
    /* synthetic */ void m2108lambda$dumpDependencies$3$orgapachetoolsanttaskdefsoptionaldependDepend(String str, ClassFileInfo classFileInfo) {
        log("    " + str + " in " + classFileInfo.absoluteFile.getPath(), 4);
    }

    /* JADX INFO: renamed from: lambda$dumpDependencies$6$org-apache-tools-ant-taskdefs-optional-depend-Depend, reason: not valid java name */
    /* synthetic */ void m2111lambda$dumpDependencies$6$orgapachetoolsanttaskdefsoptionaldependDepend(String str, Set set) {
        log(" Class " + str + " depends on:", 4);
        set.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2110lambda$dumpDependencies$5$orgapachetoolsanttaskdefsoptionaldependDepend((File) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$dumpDependencies$5$org-apache-tools-ant-taskdefs-optional-depend-Depend, reason: not valid java name */
    /* synthetic */ void m2110lambda$dumpDependencies$5$orgapachetoolsanttaskdefsoptionaldependDepend(File file) {
        log("    " + file.getPath(), 4);
    }

    private void determineOutOfDateClasses() {
        ClassFileInfo classFileInfo;
        this.outOfDateClasses = new HashMap();
        directories(this.srcPath).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda9
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2107lambda$determineOutOfDateClasses$7$orgapachetoolsanttaskdefsoptionaldependDepend((File) obj);
            }
        });
        Map<String, Set<File>> map = this.classpathDependencies;
        if (map == null) {
            return;
        }
        for (Map.Entry<String, Set<File>> entry : map.entrySet()) {
            String key = entry.getKey();
            if (!this.outOfDateClasses.containsKey(key) && (classFileInfo = this.classFileInfoMap.get(key)) != null) {
                for (File file : entry.getValue()) {
                    if (file.lastModified() > classFileInfo.absoluteFile.lastModified()) {
                        log("Class " + key + " is out of date with respect to " + file, 4);
                        this.outOfDateClasses.put(key, key);
                        break;
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: lambda$determineOutOfDateClasses$7$org-apache-tools-ant-taskdefs-optional-depend-Depend, reason: not valid java name */
    /* synthetic */ void m2107lambda$determineOutOfDateClasses$7$orgapachetoolsanttaskdefsoptionaldependDepend(File file) {
        scanDir(file, getDirectoryScanner(file).getIncludedFiles());
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            Path path = this.srcPath;
            if (path == null) {
                throw new BuildException("srcdir attribute must be set", getLocation());
            }
            if (!directories(path).findAny().isPresent()) {
                throw new BuildException("srcdir attribute must be non-empty", getLocation());
            }
            if (this.destPath == null) {
                this.destPath = this.srcPath;
            }
            File file = this.cache;
            if (file != null && file.exists() && !this.cache.isDirectory()) {
                throw new BuildException("The cache, if specified, must point to a directory");
            }
            File file2 = this.cache;
            if (file2 != null && !file2.exists()) {
                this.cache.mkdirs();
            }
            determineDependencies();
            if (this.dump) {
                dumpDependencies();
            }
            determineOutOfDateClasses();
            int iDeleteAllAffectedFiles = deleteAllAffectedFiles();
            log("Deleted " + iDeleteAllAffectedFiles + " out of date files in " + ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000) + " seconds", iDeleteAllAffectedFiles > 0 ? 2 : 4);
        } catch (Exception e) {
            throw new BuildException(e);
        }
    }

    protected void scanDir(File file, String[] strArr) {
        for (String str : strArr) {
            File file2 = new File(file, str);
            if (str.endsWith(".java")) {
                String path = file2.getPath();
                String strConvertSlashName = ClassFileUtils.convertSlashName(path.substring(file.getPath().length() + 1, path.length() - 5));
                ClassFileInfo classFileInfo = this.classFileInfoMap.get(strConvertSlashName);
                if (classFileInfo == null) {
                    this.outOfDateClasses.put(strConvertSlashName, strConvertSlashName);
                } else if (file2.lastModified() > classFileInfo.absoluteFile.lastModified()) {
                    this.outOfDateClasses.put(strConvertSlashName, strConvertSlashName);
                }
            }
        }
    }

    private List<ClassFileInfo> getClassFiles() {
        final ArrayList arrayList = new ArrayList();
        directories(this.destPath).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda16
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2112lambda$getClassFiles$8$orgapachetoolsanttaskdefsoptionaldependDepend(arrayList, (File) obj);
            }
        });
        return arrayList;
    }

    /* JADX INFO: renamed from: lambda$getClassFiles$8$org-apache-tools-ant-taskdefs-optional-depend-Depend, reason: not valid java name */
    /* synthetic */ void m2112lambda$getClassFiles$8$orgapachetoolsanttaskdefsoptionaldependDepend(List list, File file) {
        addClassFiles(list, file, file);
    }

    private File findSourceFile(String str, File file) {
        final String str2;
        int iIndexOf = str.indexOf(36);
        if (iIndexOf != -1) {
            str2 = str.substring(0, iIndexOf) + ".java";
        } else {
            str2 = str + ".java";
        }
        return (File) directories(this.srcPath).map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda10
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Depend.lambda$findSourceFile$9(str2, (File) obj);
            }
        }).filter(Predicate.isEqual(file).or(new Predicate() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda11
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((File) obj).exists();
            }
        })).findFirst().orElse(null);
    }

    static /* synthetic */ File lambda$findSourceFile$9(String str, File file) {
        return new File(file, str);
    }

    private void addClassFiles(List<ClassFileInfo> list, File file, File file2) {
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles == null) {
            return;
        }
        int length = file2.getPath().length();
        File fileFindSourceFile = null;
        for (File file3 : fileArrListFiles) {
            if (file3.getName().endsWith(".class")) {
                ClassFileInfo classFileInfo = new ClassFileInfo();
                classFileInfo.absoluteFile = file3;
                String strSubstring = file3.getPath().substring(length + 1, file3.getPath().length() - 6);
                classFileInfo.className = ClassFileUtils.convertSlashName(strSubstring);
                fileFindSourceFile = findSourceFile(strSubstring, fileFindSourceFile);
                classFileInfo.sourceFile = fileFindSourceFile;
                list.add(classFileInfo);
            } else {
                addClassFiles(list, file3, file2);
            }
        }
    }

    public void setSrcdir(Path path) {
        this.srcPath = path;
    }

    public void setDestDir(Path path) {
        this.destPath = path;
    }

    public void setCache(File file) {
        this.cache = file;
    }

    public void setClosure(boolean z) {
        this.closure = z;
    }

    public void setDump(boolean z) {
        this.dump = z;
    }

    private Stream<File> directories(ResourceCollection resourceCollection) {
        return resourceCollection.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda12
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Depend.lambda$directories$10((Resource) obj);
            }
        }).filter(new Predicate() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda13
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Objects.nonNull((FileProvider) obj);
            }
        }).map(new ImportTask$$ExternalSyntheticLambda0()).filter(new Predicate() { // from class: org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda14
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((File) obj).isDirectory();
            }
        });
    }

    static /* synthetic */ FileProvider lambda$directories$10(Resource resource) {
        return (FileProvider) resource.as(FileProvider.class);
    }
}
