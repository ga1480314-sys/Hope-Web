package org.apache.tools.ant.types;

import java.io.File;
import java.io.IOException;
import java.util.Map;
import java.util.function.Consumer;
import java.util.function.Supplier;
import java.util.zip.ZipException;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.taskdefs.ImportTask$$ExternalSyntheticLambda0;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.ZipResource;
import org.apache.tools.ant.util.StreamUtils;
import org.apache.tools.zip.ZipEntry;
import org.apache.tools.zip.ZipFile;

/* JADX INFO: loaded from: classes2.dex */
public class ZipScanner extends ArchiveScanner {
    @Override // org.apache.tools.ant.types.ArchiveScanner
    protected void fillMapsFromArchive(Resource resource, final String str, final Map<String, Resource> map, final Map<String, Resource> map2, final Map<String, Resource> map3, final Map<String, Resource> map4) {
        final File file = (File) resource.asOptional(FileProvider.class).map(new ImportTask$$ExternalSyntheticLambda0()).orElseThrow(new Supplier() { // from class: org.apache.tools.ant.types.ZipScanner$$ExternalSyntheticLambda0
            @Override // java.util.function.Supplier
            public final Object get() {
                return ZipScanner.lambda$fillMapsFromArchive$0();
            }
        });
        try {
            ZipFile zipFile = new ZipFile(file, str);
            try {
                StreamUtils.enumerationAsStream(zipFile.getEntries()).forEach(new Consumer() { // from class: org.apache.tools.ant.types.ZipScanner$$ExternalSyntheticLambda1
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        this.f$0.m2134lambda$fillMapsFromArchive$1$orgapachetoolsanttypesZipScanner(file, str, map3, map4, map, map2, (ZipEntry) obj);
                    }
                });
                zipFile.close();
            } catch (Throwable th) {
                try {
                    zipFile.close();
                    throw th;
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                    throw th;
                }
            }
        } catch (ZipException e) {
            throw new BuildException("Problem reading " + file, e);
        } catch (IOException e2) {
            throw new BuildException("Problem opening " + file, e2);
        }
    }

    static /* synthetic */ BuildException lambda$fillMapsFromArchive$0() {
        return new BuildException("Only file provider resources are supported");
    }

    /* JADX INFO: renamed from: lambda$fillMapsFromArchive$1$org-apache-tools-ant-types-ZipScanner, reason: not valid java name */
    /* synthetic */ void m2134lambda$fillMapsFromArchive$1$orgapachetoolsanttypesZipScanner(File file, String str, Map map, Map map2, Map map3, Map map4, ZipEntry zipEntry) {
        ZipResource zipResource = new ZipResource(file, str, zipEntry);
        String name = zipEntry.getName();
        if (zipEntry.isDirectory()) {
            String strTrimSeparator = trimSeparator(name);
            map.put(strTrimSeparator, zipResource);
            if (match(strTrimSeparator)) {
                map2.put(strTrimSeparator, zipResource);
                return;
            }
            return;
        }
        map3.put(name, zipResource);
        if (match(name)) {
            map4.put(name, zipResource);
        }
    }
}
