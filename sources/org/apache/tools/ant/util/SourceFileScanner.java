package org.apache.tools.ant.util;

import java.io.File;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.stream.Stream;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.Sync$MyCopy$$ExternalSyntheticLambda0;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceFactory;
import org.apache.tools.ant.types.resources.FileResource;

/* JADX INFO: loaded from: classes2.dex */
public class SourceFileScanner implements ResourceFactory {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private File destDir;
    protected Task task;

    public SourceFileScanner(Task task) {
        this.task = task;
    }

    public String[] restrict(String[] strArr, File file, File file2, FileNameMapper fileNameMapper) {
        return restrict(strArr, file, file2, fileNameMapper, FILE_UTILS.getFileTimestampGranularity());
    }

    public String[] restrict(String[] strArr, final File file, File file2, FileNameMapper fileNameMapper, long j) {
        this.destDir = file2;
        return (String[]) Stream.of((Object[]) ResourceUtils.selectOutOfDateSources(this.task, (Resource[]) Stream.of((Object[]) strArr).map(new Function() { // from class: org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return this.f$0.m2155lambda$restrict$0$orgapachetoolsantutilSourceFileScanner(file, (String) obj);
            }
        }).toArray(new IntFunction() { // from class: org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda1
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return SourceFileScanner.lambda$restrict$1(i);
            }
        }), fileNameMapper, this, j)).map(new Sync$MyCopy$$ExternalSyntheticLambda0()).toArray(new IntFunction() { // from class: org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda2
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return SourceFileScanner.lambda$restrict$2(i);
            }
        });
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [org.apache.tools.ant.util.SourceFileScanner$1] */
    /* JADX INFO: renamed from: lambda$restrict$0$org-apache-tools-ant-util-SourceFileScanner, reason: not valid java name */
    /* synthetic */ AnonymousClass1 m2155lambda$restrict$0$orgapachetoolsantutilSourceFileScanner(File file, final String str) {
        return new FileResource(file, str) { // from class: org.apache.tools.ant.util.SourceFileScanner.1
            @Override // org.apache.tools.ant.types.resources.FileResource, org.apache.tools.ant.types.Resource
            public String getName() {
                return str;
            }
        };
    }

    static /* synthetic */ Resource[] lambda$restrict$1(int i) {
        return new Resource[i];
    }

    static /* synthetic */ String[] lambda$restrict$2(int i) {
        return new String[i];
    }

    public File[] restrictAsFiles(String[] strArr, File file, File file2, FileNameMapper fileNameMapper) {
        return restrictAsFiles(strArr, file, file2, fileNameMapper, FILE_UTILS.getFileTimestampGranularity());
    }

    public File[] restrictAsFiles(String[] strArr, final File file, File file2, FileNameMapper fileNameMapper, long j) {
        return (File[]) Stream.of((Object[]) restrict(strArr, file, file2, fileNameMapper, j)).map(new Function() { // from class: org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return SourceFileScanner.lambda$restrictAsFiles$3(file, (String) obj);
            }
        }).toArray(new IntFunction() { // from class: org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda4
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return SourceFileScanner.lambda$restrictAsFiles$4(i);
            }
        });
    }

    static /* synthetic */ File lambda$restrictAsFiles$3(File file, String str) {
        return new File(file, str);
    }

    static /* synthetic */ File[] lambda$restrictAsFiles$4(int i) {
        return new File[i];
    }

    @Override // org.apache.tools.ant.types.ResourceFactory
    public Resource getResource(String str) {
        return new FileResource(this.destDir, str);
    }
}
