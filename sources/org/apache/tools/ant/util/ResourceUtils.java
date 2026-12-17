package org.apache.tools.ant.util;

import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Reader;
import java.nio.channels.FileChannel;
import java.nio.charset.Charset;
import java.nio.file.StandardOpenOption;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.ProjectComponent;
import org.apache.tools.ant.filters.util.ChainReaderHelper;
import org.apache.tools.ant.taskdefs.ImportTask$$ExternalSyntheticLambda0;
import org.apache.tools.ant.types.FilterChain;
import org.apache.tools.ant.types.FilterSetCollection;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.ResourceFactory;
import org.apache.tools.ant.types.TimeComparison;
import org.apache.tools.ant.types.resources.Appendable;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.types.resources.Resources;
import org.apache.tools.ant.types.resources.Restrict;
import org.apache.tools.ant.types.resources.StringResource;
import org.apache.tools.ant.types.resources.Touchable;
import org.apache.tools.ant.types.resources.Union;
import org.apache.tools.ant.types.resources.selectors.Date;
import org.apache.tools.ant.types.resources.selectors.ResourceSelector;
import org.apache.tools.ant.types.selectors.SelectorUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class ResourceUtils {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();

    @Deprecated
    public static final String ISO_8859_1 = "ISO-8859-1";
    private static final long MAX_IO_CHUNK_SIZE = 16777216;

    public interface ResourceSelectorProvider {
        ResourceSelector getTargetSelectorForSource(Resource resource);
    }

    public static Resource[] selectOutOfDateSources(ProjectComponent projectComponent, Resource[] resourceArr, FileNameMapper fileNameMapper, ResourceFactory resourceFactory) {
        return selectOutOfDateSources(projectComponent, resourceArr, fileNameMapper, resourceFactory, FILE_UTILS.getFileTimestampGranularity());
    }

    public static Resource[] selectOutOfDateSources(ProjectComponent projectComponent, Resource[] resourceArr, FileNameMapper fileNameMapper, ResourceFactory resourceFactory, long j) {
        Union union = new Union();
        union.addAll(Arrays.asList(resourceArr));
        ResourceCollection resourceCollectionSelectOutOfDateSources = selectOutOfDateSources(projectComponent, union, fileNameMapper, resourceFactory, j);
        return resourceCollectionSelectOutOfDateSources.size() == 0 ? new Resource[0] : ((Union) resourceCollectionSelectOutOfDateSources).listResources();
    }

    public static ResourceCollection selectOutOfDateSources(ProjectComponent projectComponent, ResourceCollection resourceCollection, FileNameMapper fileNameMapper, ResourceFactory resourceFactory, final long j) {
        logFuture(projectComponent, resourceCollection, j);
        return selectSources(projectComponent, resourceCollection, fileNameMapper, resourceFactory, new ResourceSelectorProvider() { // from class: org.apache.tools.ant.util.ResourceUtils$$ExternalSyntheticLambda2
            @Override // org.apache.tools.ant.util.ResourceUtils.ResourceSelectorProvider
            public final ResourceSelector getTargetSelectorForSource(Resource resource) {
                return ResourceUtils.lambda$selectOutOfDateSources$1(j, resource);
            }
        });
    }

    static /* synthetic */ ResourceSelector lambda$selectOutOfDateSources$1(final long j, final Resource resource) {
        return new ResourceSelector() { // from class: org.apache.tools.ant.util.ResourceUtils$$ExternalSyntheticLambda3
            @Override // org.apache.tools.ant.types.resources.selectors.ResourceSelector
            public final boolean isSelected(Resource resource2) {
                return SelectorUtils.isOutOfDate(resource, resource2, j);
            }
        };
    }

    public static ResourceCollection selectSources(ProjectComponent projectComponent, ResourceCollection resourceCollection, FileNameMapper fileNameMapper, ResourceFactory resourceFactory, ResourceSelectorProvider resourceSelectorProvider) {
        String[] strArrMapFileName;
        if (resourceCollection.isEmpty()) {
            projectComponent.log("No sources found.", 3);
            return Resources.NONE;
        }
        Union union = Union.getInstance(resourceCollection);
        Union union2 = new Union();
        for (Resource resource : union) {
            String name = resource.getName();
            if (name != null) {
                name = name.replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar);
            }
            try {
                strArrMapFileName = fileNameMapper.mapFileName(name);
            } catch (Exception e) {
                projectComponent.log("Caught " + e + " mapping resource " + resource, 3);
                strArrMapFileName = null;
            }
            if (strArrMapFileName == null || strArrMapFileName.length == 0) {
                projectComponent.log(resource + " skipped - don't know how to handle it", 3);
            } else {
                Union union3 = new Union();
                for (String str : strArrMapFileName) {
                    if (str == null) {
                        str = "(no name)";
                    }
                    union3.add(resourceFactory.getResource(str.replace(File.separatorChar, FastIgnoreRule.PATH_SEPARATOR)));
                }
                Restrict restrict = new Restrict();
                restrict.add(resourceSelectorProvider.getTargetSelectorForSource(resource));
                restrict.add(union3);
                if (restrict.size() > 0) {
                    union2.add(resource);
                    Resource next = restrict.iterator().next();
                    projectComponent.log(resource.getName() + " added as " + next.getName() + (next.isExists() ? " is outdated." : " doesn't exist."), 3);
                } else {
                    projectComponent.log(resource.getName() + " omitted as " + union3.toString() + (union3.size() == 1 ? " is" : " are ") + " up to date.", 3);
                }
            }
        }
        return union2;
    }

    public static void copyResource(Resource resource, Resource resource2) throws IOException {
        copyResource(resource, resource2, null);
    }

    public static void copyResource(Resource resource, Resource resource2, Project project) throws IOException {
        copyResource(resource, resource2, null, null, false, false, null, null, project);
    }

    public static void copyResource(Resource resource, Resource resource2, FilterSetCollection filterSetCollection, Vector<FilterChain> vector, boolean z, boolean z2, String str, String str2, Project project) throws IOException {
        copyResource(resource, resource2, filterSetCollection, vector, z, z2, false, str, str2, project);
    }

    public static void copyResource(Resource resource, Resource resource2, FilterSetCollection filterSetCollection, Vector<FilterChain> vector, boolean z, boolean z2, boolean z3, String str, String str2, Project project) throws IOException {
        copyResource(resource, resource2, filterSetCollection, vector, z, z2, z3, str, str2, project, false);
    }

    public static void copyResource(final Resource resource, Resource resource2, FilterSetCollection filterSetCollection, Vector<FilterChain> vector, boolean z, boolean z2, boolean z3, String str, String str2, Project project, boolean z4) throws IOException {
        if (z || SelectorUtils.isOutOfDate(resource, resource2, FileUtils.getFileUtils().getFileTimestampGranularity())) {
            boolean z5 = false;
            boolean z6 = filterSetCollection != null && filterSetCollection.hasFilters();
            boolean z7 = (vector == null || vector.isEmpty()) ? false : true;
            String str3 = (String) resource.asOptional(StringResource.class).map(new Function() { // from class: org.apache.tools.ant.util.ResourceUtils$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((StringResource) obj).getEncoding();
                }
            }).orElse(str);
            File file = (File) resource2.asOptional(FileProvider.class).map(new ImportTask$$ExternalSyntheticLambda0()).orElse(null);
            if (file != null && file.isFile() && !file.canWrite()) {
                if (!z4) {
                    throw new ReadOnlyTargetFileException(file);
                }
                if (!FILE_UTILS.tryHardToDelete(file)) {
                    throw new IOException("failed to delete read-only destination file " + file);
                }
            }
            if (z6) {
                copyWithFilterSets(resource, resource2, filterSetCollection, vector, z3, str3, str2, project);
            } else if (z7 || ((str3 != null && !str3.equals(str2)) || (str3 == null && str2 != null))) {
                copyWithFilterChainsOrTranscoding(resource, resource2, vector, z3, str3, str2, project);
            } else {
                if (resource.as(FileProvider.class) != null && file != null && !z3) {
                    File file2 = ((FileProvider) resource.as(FileProvider.class)).getFile();
                    try {
                        copyUsingFileChannels(file2, file, project);
                        z5 = true;
                    } catch (IOException e) {
                        String str4 = "Attempt to copy " + file2 + " to " + file + " using NIO Channels failed due to '" + e.getMessage() + "'.  Falling back to streams.";
                        if (project != null) {
                            project.log(str4, 1);
                        } else {
                            System.err.println(str4);
                        }
                    }
                }
                if (!z5) {
                    copyUsingStreams(resource, resource2, z3, project);
                }
            }
            if (z2) {
                resource2.asOptional(Touchable.class).ifPresent(new Consumer() { // from class: org.apache.tools.ant.util.ResourceUtils$$ExternalSyntheticLambda1
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        ResourceUtils.setLastModified((Touchable) obj, resource.getLastModified());
                    }
                });
            }
        }
    }

    public static void setLastModified(Touchable touchable, long j) {
        if (j < 0) {
            j = System.currentTimeMillis();
        }
        touchable.touch(j);
    }

    public static boolean contentEquals(Resource resource, Resource resource2, boolean z) throws IOException {
        if (resource.isExists() != resource2.isExists()) {
            return false;
        }
        if (!resource.isExists()) {
            return true;
        }
        if (resource.isDirectory() || resource2.isDirectory()) {
            return false;
        }
        if (resource.equals(resource2)) {
            return true;
        }
        if (!z) {
            long size = resource.getSize();
            long size2 = resource2.getSize();
            if (size != -1 && size2 != -1 && size != size2) {
                return false;
            }
        }
        return compareContent(resource, resource2, z) == 0;
    }

    public static int compareContent(Resource resource, Resource resource2, boolean z) throws IOException {
        if (resource.equals(resource2)) {
            return 0;
        }
        boolean zIsExists = resource.isExists();
        boolean zIsExists2 = resource2.isExists();
        if (!zIsExists && !zIsExists2) {
            return 0;
        }
        if (zIsExists != zIsExists2) {
            return zIsExists ? 1 : -1;
        }
        boolean zIsDirectory = resource.isDirectory();
        boolean zIsDirectory2 = resource2.isDirectory();
        if (zIsDirectory && zIsDirectory2) {
            return 0;
        }
        if (zIsDirectory || zIsDirectory2) {
            return zIsDirectory ? -1 : 1;
        }
        return z ? textCompare(resource, resource2) : binaryCompare(resource, resource2);
    }

    public static FileResource asFileResource(FileProvider fileProvider) {
        if ((fileProvider instanceof FileResource) || fileProvider == null) {
            return (FileResource) fileProvider;
        }
        return new FileResource(Project.getProject(fileProvider), fileProvider.getFile());
    }

    private static int binaryCompare(Resource resource, Resource resource2) throws IOException {
        int i;
        int i2;
        int i3;
        BufferedInputStream bufferedInputStream = new BufferedInputStream(resource.getInputStream());
        try {
            BufferedInputStream bufferedInputStream2 = new BufferedInputStream(resource2.getInputStream());
            do {
                try {
                    i = bufferedInputStream.read();
                    if (i != -1) {
                        i3 = bufferedInputStream2.read();
                    } else {
                        i2 = bufferedInputStream2.read() == -1 ? 0 : -1;
                        bufferedInputStream2.close();
                        bufferedInputStream.close();
                        return i2;
                    }
                } catch (Throwable th) {
                    try {
                        bufferedInputStream2.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
                try {
                    bufferedInputStream.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
                throw th;
            } while (i == i3);
            i2 = i > i3 ? 1 : -1;
            bufferedInputStream2.close();
            bufferedInputStream.close();
            return i2;
        } catch (Throwable th4) {
            bufferedInputStream.close();
            throw th4;
        }
    }

    private static int textCompare(Resource resource, Resource resource2) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(resource.getInputStream()));
        try {
            BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(resource2.getInputStream()));
            try {
                for (String line = bufferedReader.readLine(); line != null; line = bufferedReader.readLine()) {
                    String line2 = bufferedReader2.readLine();
                    if (!line.equals(line2)) {
                        if (line2 != null) {
                            int iCompareTo = line.compareTo(line2);
                            bufferedReader2.close();
                            bufferedReader.close();
                            return iCompareTo;
                        }
                        bufferedReader2.close();
                        bufferedReader.close();
                        return 1;
                    }
                }
                int i = bufferedReader2.readLine() == null ? 0 : -1;
                bufferedReader2.close();
                bufferedReader.close();
                return i;
            } catch (Throwable th) {
                try {
                    bufferedReader2.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            try {
                bufferedReader.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }

    private static void logFuture(ProjectComponent projectComponent, ResourceCollection resourceCollection, long j) {
        long jCurrentTimeMillis = System.currentTimeMillis() + j;
        Date date = new Date();
        date.setMillis(jCurrentTimeMillis);
        date.setWhen(TimeComparison.AFTER);
        Restrict restrict = new Restrict();
        restrict.add(date);
        restrict.add(resourceCollection);
        Iterator<Resource> it = restrict.iterator();
        while (it.hasNext()) {
            projectComponent.log("Warning: " + it.next().getName() + " modified in the future.", 1);
        }
    }

    private static void copyWithFilterSets(Resource resource, Resource resource2, FilterSetCollection filterSetCollection, Vector<FilterChain> vector, boolean z, String str, String str2, Project project) throws IOException {
        if (areSame(resource, resource2)) {
            log(project, "Skipping (self) copy of " + resource + " to " + resource2);
            return;
        }
        Reader readerFilterWith = filterWith(project, str, vector, resource.getInputStream());
        try {
            BufferedWriter bufferedWriter = new BufferedWriter(new OutputStreamWriter(getOutputStream(resource2, z, project), charsetFor(str2)));
            try {
                LineTokenizer lineTokenizer = new LineTokenizer();
                lineTokenizer.setIncludeDelims(true);
                for (String token = lineTokenizer.getToken(readerFilterWith); token != null; token = lineTokenizer.getToken(readerFilterWith)) {
                    if (token.isEmpty()) {
                        bufferedWriter.newLine();
                    } else {
                        bufferedWriter.write(filterSetCollection.replaceTokens(token));
                    }
                }
                bufferedWriter.close();
                if (readerFilterWith != null) {
                    readerFilterWith.close();
                }
            } catch (Throwable th) {
                try {
                    bufferedWriter.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (readerFilterWith != null) {
                try {
                    readerFilterWith.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    private static Reader filterWith(Project project, String str, Vector<FilterChain> vector, InputStream inputStream) {
        Reader inputStreamReader = new InputStreamReader(inputStream, charsetFor(str));
        if (vector != null && !vector.isEmpty()) {
            ChainReaderHelper chainReaderHelper = new ChainReaderHelper();
            chainReaderHelper.setBufferSize(8192);
            chainReaderHelper.setPrimaryReader(inputStreamReader);
            chainReaderHelper.setFilterChains(vector);
            chainReaderHelper.setProject(project);
            inputStreamReader = chainReaderHelper.getAssembledReader();
        }
        return new BufferedReader(inputStreamReader);
    }

    private static Charset charsetFor(String str) {
        return str == null ? Charset.defaultCharset() : Charset.forName(str);
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0063 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private static void copyWithFilterChainsOrTranscoding(Resource resource, Resource resource2, Vector<FilterChain> vector, boolean z, String str, String str2, Project project) throws IOException {
        if (areSame(resource, resource2)) {
            log(project, "Skipping (self) copy of " + resource + " to " + resource2);
            return;
        }
        Reader readerFilterWith = filterWith(project, str, vector, resource.getInputStream());
        try {
            BufferedWriter bufferedWriter = new BufferedWriter(new OutputStreamWriter(getOutputStream(resource2, z, project), charsetFor(str2)));
            try {
                char[] cArr = new char[8192];
                while (true) {
                    int i = readerFilterWith.read(cArr, 0, 8192);
                    if (i == -1) {
                        break;
                    } else {
                        bufferedWriter.write(cArr, 0, i);
                    }
                    if (readerFilterWith != null) {
                        try {
                            readerFilterWith.close();
                        } catch (Throwable th) {
                            th.addSuppressed(th);
                        }
                    }
                    throw th;
                }
                bufferedWriter.close();
                if (readerFilterWith != null) {
                    readerFilterWith.close();
                }
            } catch (Throwable th2) {
                try {
                    bufferedWriter.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (Throwable th4) {
            if (readerFilterWith != null) {
                readerFilterWith.close();
            }
            throw th4;
        }
    }

    private static void copyUsingFileChannels(File file, File file2, Project project) throws IOException {
        if (FileUtils.getFileUtils().areSame(file, file2)) {
            log(project, "Skipping (self) copy of " + file + " to " + file2);
            return;
        }
        File parentFile = file2.getParentFile();
        if (parentFile != null && !parentFile.isDirectory() && !parentFile.mkdirs() && !parentFile.isDirectory()) {
            throw new IOException("failed to create the parent directory for " + file2);
        }
        FileChannel fileChannelOpen = FileChannel.open(file.toPath(), StandardOpenOption.READ);
        try {
            FileChannel fileChannelOpen2 = FileChannel.open(file2.toPath(), StandardOpenOption.CREATE, StandardOpenOption.TRUNCATE_EXISTING, StandardOpenOption.WRITE);
            try {
                long size = fileChannelOpen.size();
                for (long jTransferFrom = 0; jTransferFrom < size; jTransferFrom += fileChannelOpen2.transferFrom(fileChannelOpen, jTransferFrom, Math.min(MAX_IO_CHUNK_SIZE, size - jTransferFrom))) {
                }
                if (fileChannelOpen2 != null) {
                    fileChannelOpen2.close();
                }
                if (fileChannelOpen != null) {
                    fileChannelOpen.close();
                }
            } catch (Throwable th) {
                if (fileChannelOpen2 != null) {
                    try {
                        fileChannelOpen2.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (fileChannelOpen != null) {
                try {
                    fileChannelOpen.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    private static void copyUsingStreams(Resource resource, Resource resource2, boolean z, Project project) throws IOException {
        if (areSame(resource, resource2)) {
            log(project, "Skipping (self) copy of " + resource + " to " + resource2);
            return;
        }
        InputStream inputStream = resource.getInputStream();
        try {
            OutputStream outputStream = getOutputStream(resource2, z, project);
            try {
                byte[] bArr = new byte[8192];
                int i = 0;
                do {
                    outputStream.write(bArr, 0, i);
                    i = inputStream.read(bArr, 0, 8192);
                } while (i != -1);
                if (outputStream != null) {
                    outputStream.close();
                }
                if (inputStream != null) {
                    inputStream.close();
                }
            } catch (Throwable th) {
                if (outputStream != null) {
                    try {
                        outputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    private static OutputStream getOutputStream(Resource resource, boolean z, Project project) throws IOException {
        if (z) {
            Appendable appendable = (Appendable) resource.as(Appendable.class);
            if (appendable != null) {
                return appendable.getAppendOutputStream();
            }
            String str = "Appendable OutputStream not available for non-appendable resource " + resource + "; using plain OutputStream";
            if (project != null) {
                project.log(str, 3);
            } else {
                System.out.println(str);
            }
        }
        return resource.getOutputStream();
    }

    private static boolean areSame(Resource resource, Resource resource2) throws IOException {
        if (resource == null || resource2 == null) {
            return false;
        }
        FileProvider fileProvider = (FileProvider) resource.as(FileProvider.class);
        FileProvider fileProvider2 = (FileProvider) resource2.as(FileProvider.class);
        return (fileProvider == null || fileProvider2 == null || !FileUtils.getFileUtils().areSame(fileProvider.getFile(), fileProvider2.getFile())) ? false : true;
    }

    private static void log(Project project, String str) {
        log(project, str, 3);
    }

    private static void log(Project project, String str, int i) {
        if (project == null) {
            System.out.println(str);
        } else {
            project.log(str, i);
        }
    }

    public static class ReadOnlyTargetFileException extends IOException {
        private static final long serialVersionUID = 1;

        public ReadOnlyTargetFileException(File file) {
            super("can't write to read-only destination file " + file);
        }
    }
}
