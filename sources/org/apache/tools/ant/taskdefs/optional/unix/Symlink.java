package org.apache.tools.ant.taskdefs.optional.unix;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.PrintStream;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.attribute.FileAttribute;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Properties;
import java.util.Set;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.dispatch.DispatchTask;
import org.apache.tools.ant.dispatch.DispatchUtils;
import org.apache.tools.ant.taskdefs.LogOutputStream;
import org.apache.tools.ant.types.FileSet;

/* JADX INFO: loaded from: classes2.dex */
public class Symlink extends DispatchTask {
    private boolean failonerror;
    private String link;
    private String linkFileName;
    private boolean overwrite;
    private String resource;
    private List<FileSet> fileSets = new ArrayList();
    private boolean executing = false;

    @Override // org.apache.tools.ant.Task
    public void init() throws BuildException {
        super.init();
        setDefaults();
    }

    @Override // org.apache.tools.ant.Task
    public synchronized void execute() throws BuildException {
        if (this.executing) {
            throw new BuildException("Infinite recursion detected in Symlink.execute()");
        }
        try {
            this.executing = true;
            DispatchUtils.execute(this);
            this.executing = false;
        } catch (Throwable th) {
            this.executing = false;
            throw th;
        }
    }

    public void single() throws BuildException {
        try {
            String str = this.resource;
            if (str == null) {
                handleError("Must define the resource to symlink to!");
                return;
            }
            String str2 = this.link;
            if (str2 == null) {
                handleError("Must define the link name for symlink!");
            } else {
                doLink(str, str2);
            }
        } finally {
            setDefaults();
        }
    }

    public void delete() throws BuildException {
        try {
            try {
                String str = this.link;
                if (str == null) {
                    handleError("Must define the link name for symlink!");
                    return;
                }
                Path path = Paths.get(str, new String[0]);
                if (!Files.isSymbolicLink(path)) {
                    log("Skipping deletion of " + path + " since it's not a symlink", 3);
                } else {
                    log("Removing symlink: " + this.link);
                    deleteSymLink(path);
                }
            } catch (IOException e) {
                handleError(e.getMessage());
            }
        } finally {
            setDefaults();
        }
    }

    public void recreate() throws BuildException {
        try {
            if (this.fileSets.isEmpty()) {
                handleError("File set identifying link file(s) required for action recreate");
                setDefaults();
                return;
            }
            Properties propertiesLoadLinks = loadLinks(this.fileSets);
            for (String str : propertiesLoadLinks.stringPropertyNames()) {
                String property = propertiesLoadLinks.getProperty(str);
                try {
                    if (Files.isSymbolicLink(Paths.get(str, new String[0])) && new File(str).getCanonicalPath().equals(new File(property).getCanonicalPath())) {
                        log("not recreating " + str + " as it points to the correct target already", 4);
                    } else {
                        doLink(property, str);
                    }
                } catch (IOException e) {
                    String str2 = "Failed to check if path " + str + " is a symbolic link, linking to " + property;
                    if (this.failonerror) {
                        throw new BuildException(str2, e);
                    }
                    log(str2, 2);
                }
            }
            setDefaults();
        } catch (Throwable th) {
            setDefaults();
            throw th;
        }
    }

    public void record() throws BuildException {
        try {
            if (this.fileSets.isEmpty()) {
                handleError("Fileset identifying links to record required");
            } else {
                if (this.linkFileName == null) {
                    handleError("Name of file to record links in required");
                    return;
                }
                final HashMap map = new HashMap();
                findLinks(this.fileSets).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.unix.Symlink$$ExternalSyntheticLambda3
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        File file = (File) obj;
                        ((List) map.computeIfAbsent(file.getParentFile(), new Function() { // from class: org.apache.tools.ant.taskdefs.optional.unix.Symlink$$ExternalSyntheticLambda0
                            @Override // java.util.function.Function
                            public final Object apply(Object obj2) {
                                return Symlink.lambda$record$0((File) obj2);
                            }
                        })).add(file);
                    }
                });
                map.forEach(new BiConsumer() { // from class: org.apache.tools.ant.taskdefs.optional.unix.Symlink$$ExternalSyntheticLambda4
                    @Override // java.util.function.BiConsumer
                    public final void accept(Object obj, Object obj2) {
                        this.f$0.m2125lambda$record$2$orgapachetoolsanttaskdefsoptionalunixSymlink((File) obj, (List) obj2);
                    }
                });
            }
        } finally {
            setDefaults();
        }
    }

    static /* synthetic */ List lambda$record$0(File file) {
        return new ArrayList();
    }

    /* JADX INFO: renamed from: lambda$record$2$org-apache-tools-ant-taskdefs-optional-unix-Symlink, reason: not valid java name */
    /* synthetic */ void m2125lambda$record$2$orgapachetoolsanttaskdefsoptionalunixSymlink(File file, List list) {
        Properties properties = new Properties();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            File file2 = (File) it.next();
            try {
                properties.put(file2.getName(), file2.getCanonicalPath());
            } catch (IOException unused) {
                handleError("Couldn't get canonical name of parent link");
            }
        }
        writePropertyFile(properties, file);
    }

    private void setDefaults() {
        this.resource = null;
        this.link = null;
        this.linkFileName = null;
        this.failonerror = true;
        this.overwrite = false;
        setAction("single");
        this.fileSets.clear();
    }

    public void setOverwrite(boolean z) {
        this.overwrite = z;
    }

    public void setFailOnError(boolean z) {
        this.failonerror = z;
    }

    @Override // org.apache.tools.ant.dispatch.DispatchTask
    public void setAction(String str) {
        super.setAction(str);
    }

    public void setLink(String str) {
        this.link = str;
    }

    public void setResource(String str) {
        this.resource = str;
    }

    public void setLinkfilename(String str) {
        this.linkFileName = str;
    }

    public void addFileset(FileSet fileSet) {
        this.fileSets.add(fileSet);
    }

    @Deprecated
    public static void deleteSymlink(String str) throws IOException {
        deleteSymlink(Paths.get(str, new String[0]).toFile());
    }

    @Deprecated
    public static void deleteSymlink(File file) throws IOException {
        if (Files.isSymbolicLink(file.toPath())) {
            deleteSymLink(file.toPath());
        }
    }

    private void writePropertyFile(Properties properties, File file) throws BuildException {
        try {
            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(Files.newOutputStream(new File(file, this.linkFileName).toPath(), new OpenOption[0]));
            try {
                properties.store(bufferedOutputStream, "Symlinks from " + file);
                bufferedOutputStream.close();
            } catch (Throwable th) {
                try {
                    bufferedOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException(e, getLocation());
        }
    }

    private void handleError(String str) {
        if (this.failonerror) {
            throw new BuildException(str);
        }
        log(str);
    }

    private void doLink(String str, String str2) throws BuildException {
        Path path = Paths.get(str2, new String[0]);
        Path path2 = Paths.get(str, new String[0]);
        if (!Files.exists(path, LinkOption.NOFOLLOW_LINKS)) {
            try {
                log("creating symlink " + path + " -> " + path2, 4);
                Files.createSymbolicLink(path, path2, new FileAttribute[0]);
                return;
            } catch (IOException e) {
                if (this.failonerror) {
                    throw new BuildException("Failed to create symlink " + str2 + " to target " + str, e);
                }
                log("Unable to create symlink " + str2 + " to target " + str, e, 2);
                return;
            }
        }
        if (!this.overwrite) {
            log("Skipping symlink creation, since file at " + str2 + " already exists and overwrite is set to false", 2);
            return;
        }
        if (!path.toFile().delete()) {
            handleError("Deletion of file at " + str2 + " failed, while trying to overwrite it with a symlink");
            return;
        }
        try {
            log("creating symlink " + path + " -> " + path2 + " after removing original", 4);
            Files.createSymbolicLink(path, path2, new FileAttribute[0]);
        } catch (IOException e2) {
            if (this.failonerror) {
                throw new BuildException("Failed to create symlink " + str2 + " to target " + str, e2);
            }
            log("Unable to create symlink " + str2 + " to target " + str, e2, 2);
        }
    }

    private Set<File> findLinks(List<FileSet> list) {
        final HashSet hashSet = new HashSet();
        for (FileSet fileSet : list) {
            DirectoryScanner directoryScanner = fileSet.getDirectoryScanner(getProject());
            final File dir = fileSet.getDir(getProject());
            Stream.of((Object[]) new String[][]{directoryScanner.getIncludedFiles(), directoryScanner.getIncludedDirectories()}).flatMap(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.unix.Symlink$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return Stream.of((Object[]) obj);
                }
            }).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.unix.Symlink$$ExternalSyntheticLambda2
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m2124lambda$findLinks$3$orgapachetoolsanttaskdefsoptionalunixSymlink(dir, hashSet, (String) obj);
                }
            });
        }
        return hashSet;
    }

    /* JADX INFO: renamed from: lambda$findLinks$3$org-apache-tools-ant-taskdefs-optional-unix-Symlink, reason: not valid java name */
    /* synthetic */ void m2124lambda$findLinks$3$orgapachetoolsanttaskdefsoptionalunixSymlink(File file, Set set, String str) {
        try {
            File file2 = new File(file, str);
            File file3 = new File(file2.getParentFile().getCanonicalPath(), file2.getName());
            if (Files.isSymbolicLink(file3.toPath())) {
                set.add(file3);
            }
        } catch (IOException unused) {
            handleError("IOException: " + str + " omitted");
        }
    }

    private Properties loadLinks(List<FileSet> list) {
        Properties properties = new Properties();
        for (FileSet fileSet : list) {
            DirectoryScanner directoryScanner = new DirectoryScanner();
            fileSet.setupDirectoryScanner(directoryScanner, getProject());
            directoryScanner.setFollowSymlinks(false);
            directoryScanner.scan();
            File dir = fileSet.getDir(getProject());
            for (String str : directoryScanner.getIncludedFiles()) {
                File file = new File(dir, str);
                File parentFile = file.getParentFile();
                Properties properties2 = new Properties();
                try {
                    BufferedInputStream bufferedInputStream = new BufferedInputStream(Files.newInputStream(file.toPath(), new OpenOption[0]));
                    try {
                        properties2.load(bufferedInputStream);
                        File canonicalFile = parentFile.getCanonicalFile();
                        bufferedInputStream.close();
                        try {
                            properties2.store(new PrintStream(new LogOutputStream((Task) this, 2)), "listing properties");
                        } catch (IOException unused) {
                            log("failed to log unshortened properties");
                            properties2.list(new PrintStream(new LogOutputStream((Task) this, 2)));
                        }
                        for (String str2 : properties2.stringPropertyNames()) {
                            properties.put(new File(canonicalFile, str2).getAbsolutePath(), properties2.getProperty(str2));
                        }
                    } catch (Throwable th) {
                        try {
                            bufferedInputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (FileNotFoundException unused2) {
                    handleError("Unable to find " + str + "; skipping it.");
                } catch (IOException unused3) {
                    handleError("Unable to open " + str + " or its parent dir; skipping it.");
                }
            }
        }
        return properties;
    }

    private static void deleteSymLink(Path path) throws IOException {
        if (!path.toFile().delete()) {
            throw new IOException("Could not delete symlink at " + path);
        }
    }
}
