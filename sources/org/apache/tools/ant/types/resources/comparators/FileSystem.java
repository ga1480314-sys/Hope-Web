package org.apache.tools.ant.types.resources.comparators;

import java.io.File;
import java.util.Comparator;
import java.util.Objects;
import java.util.function.Function;
import java.util.function.Supplier;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class FileSystem extends ResourceComparator {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();

    @Override // org.apache.tools.ant.types.resources.comparators.ResourceComparator
    protected int resourceCompare(Resource resource, Resource resource2) {
        return compare(file(resource), file(resource2));
    }

    private File file(final Resource resource) {
        return ((FileProvider) resource.asOptional(FileProvider.class).orElseThrow(new Supplier() { // from class: org.apache.tools.ant.types.resources.comparators.FileSystem$$ExternalSyntheticLambda2
            @Override // java.util.function.Supplier
            public final Object get() {
                return FileSystem.lambda$file$0(resource);
            }
        })).getFile();
    }

    static /* synthetic */ ClassCastException lambda$file$0(Resource resource) {
        return new ClassCastException(resource.getClass() + " doesn't provide files");
    }

    private int compare(File file, File file2) {
        if (Objects.equals(file, file2)) {
            return 0;
        }
        final FileUtils fileUtils = FILE_UTILS;
        if (fileUtils.isLeadingPath(file, file2)) {
            return -1;
        }
        if (fileUtils.isLeadingPath(file2, file)) {
            return 1;
        }
        Function function = new Function() { // from class: org.apache.tools.ant.types.resources.comparators.FileSystem$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((File) obj).getAbsolutePath();
            }
        };
        Objects.requireNonNull(fileUtils);
        return Comparator.comparing(function.andThen(new Function() { // from class: org.apache.tools.ant.types.resources.comparators.FileSystem$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return fileUtils.normalize((String) obj);
            }
        })).compare(file, file2);
    }
}
