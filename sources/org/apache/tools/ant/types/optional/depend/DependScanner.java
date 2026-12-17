package org.apache.tools.ant.types.optional.depend;

import java.io.File;
import java.util.Objects;
import java.util.Set;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.commons.lang3.ClassUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.util.StreamUtils;
import org.apache.tools.ant.util.depend.DependencyAnalyzer;

/* JADX INFO: loaded from: classes2.dex */
public class DependScanner extends DirectoryScanner {
    public static final String DEFAULT_ANALYZER_CLASS = "org.apache.tools.ant.util.depend.bcel.FullAnalyzer";
    private Vector<File> additionalBaseDirs = new Vector<>();
    private Vector<String> included;
    private DirectoryScanner parentScanner;
    private Vector<String> rootClasses;

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public void addDefaultExcludes() {
    }

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public String[] getExcludedDirectories() {
        return null;
    }

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public String[] getExcludedFiles() {
        return null;
    }

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public String[] getIncludedDirectories() {
        return new String[0];
    }

    @Override // org.apache.tools.ant.DirectoryScanner
    public int getIncludedDirsCount() {
        return 0;
    }

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public String[] getNotIncludedDirectories() {
        return null;
    }

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public String[] getNotIncludedFiles() {
        return null;
    }

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public void setCaseSensitive(boolean z) {
    }

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public void setExcludes(String[] strArr) {
    }

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public void setIncludes(String[] strArr) {
    }

    public DependScanner(DirectoryScanner directoryScanner) {
        this.parentScanner = directoryScanner;
    }

    public synchronized void setRootClasses(Vector<String> vector) {
        this.rootClasses = vector;
    }

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public String[] getIncludedFiles() {
        return (String[]) this.included.toArray(new String[getIncludedFilesCount()]);
    }

    @Override // org.apache.tools.ant.DirectoryScanner
    public synchronized int getIncludedFilesCount() {
        Vector<String> vector;
        vector = this.included;
        if (vector == null) {
            throw new IllegalStateException();
        }
        return vector.size();
    }

    @Override // org.apache.tools.ant.DirectoryScanner, org.apache.tools.ant.FileScanner
    public synchronized void scan() throws IllegalStateException {
        this.included = new Vector<>();
        try {
            final DependencyAnalyzer dependencyAnalyzer = (DependencyAnalyzer) Class.forName("org.apache.tools.ant.util.depend.bcel.FullAnalyzer").asSubclass(DependencyAnalyzer.class).newInstance();
            dependencyAnalyzer.addClassPath(new Path(null, this.basedir.getPath()));
            Stream map = this.additionalBaseDirs.stream().map(new Function() { // from class: org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((File) obj).getPath();
                }
            }).map(new Function() { // from class: org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return DependScanner.lambda$scan$0((String) obj);
                }
            });
            Objects.requireNonNull(dependencyAnalyzer);
            map.forEach(new Consumer() { // from class: org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda2
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    dependencyAnalyzer.addClassPath((Path) obj);
                }
            });
            Vector<String> vector = this.rootClasses;
            Objects.requireNonNull(dependencyAnalyzer);
            vector.forEach(new Consumer() { // from class: org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda3
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    dependencyAnalyzer.addRootClass((String) obj);
                }
            });
            final Set set = (Set) Stream.of((Object[]) this.parentScanner.getIncludedFiles()).collect(Collectors.toSet());
            StreamUtils.enumerationAsStream(dependencyAnalyzer.getClassDependencies()).map(new Function() { // from class: org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda4
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return DependScanner.lambda$scan$1((String) obj);
                }
            }).filter(new Predicate() { // from class: org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda5
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return this.f$0.m2135lambda$scan$2$orgapachetoolsanttypesoptionaldependDependScanner(set, (String) obj);
                }
            }).forEach(new Consumer() { // from class: org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda6
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m2136lambda$scan$3$orgapachetoolsanttypesoptionaldependDependScanner((String) obj);
                }
            });
        } catch (Exception e) {
            throw new BuildException("Unable to load dependency analyzer: org.apache.tools.ant.util.depend.bcel.FullAnalyzer", e);
        }
    }

    static /* synthetic */ Path lambda$scan$0(String str) {
        return new Path(null, str);
    }

    static /* synthetic */ String lambda$scan$1(String str) {
        return str.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, File.separatorChar) + ".class";
    }

    /* JADX INFO: renamed from: lambda$scan$2$org-apache-tools-ant-types-optional-depend-DependScanner, reason: not valid java name */
    /* synthetic */ boolean m2135lambda$scan$2$orgapachetoolsanttypesoptionaldependDependScanner(Set set, String str) {
        return new File(this.basedir, str).exists() && set.contains(str);
    }

    /* JADX INFO: renamed from: lambda$scan$3$org-apache-tools-ant-types-optional-depend-DependScanner, reason: not valid java name */
    /* synthetic */ void m2136lambda$scan$3$orgapachetoolsanttypesoptionaldependDependScanner(String str) {
        this.included.addElement(str);
    }

    public void addBasedir(File file) {
        this.additionalBaseDirs.addElement(file);
    }
}
