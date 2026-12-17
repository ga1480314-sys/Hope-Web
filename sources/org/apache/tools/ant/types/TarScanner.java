package org.apache.tools.ant.types;

import java.io.IOException;
import java.util.Map;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.resources.TarResource;
import org.apache.tools.tar.TarEntry;
import org.apache.tools.tar.TarInputStream;

/* JADX INFO: loaded from: classes2.dex */
public class TarScanner extends ArchiveScanner {
    @Override // org.apache.tools.ant.types.ArchiveScanner
    protected void fillMapsFromArchive(Resource resource, String str, Map<String, Resource> map, Map<String, Resource> map2, Map<String, Resource> map3, Map<String, Resource> map4) {
        try {
            TarInputStream tarInputStream = new TarInputStream(resource.getInputStream(), str);
            while (true) {
                try {
                    try {
                        TarEntry nextEntry = tarInputStream.getNextEntry();
                        if (nextEntry != null) {
                            TarResource tarResource = new TarResource(resource, nextEntry);
                            String name = nextEntry.getName();
                            if (nextEntry.isDirectory()) {
                                String strTrimSeparator = trimSeparator(name);
                                map3.put(strTrimSeparator, tarResource);
                                if (match(strTrimSeparator)) {
                                    map4.put(strTrimSeparator, tarResource);
                                }
                            } else {
                                map.put(name, tarResource);
                                if (match(name)) {
                                    map2.put(name, tarResource);
                                }
                            }
                        } else {
                            tarInputStream.close();
                            return;
                        }
                    } catch (Throwable th) {
                        try {
                            tarInputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (IOException e) {
                    throw new BuildException("problem reading " + this.srcFile, e);
                }
            }
        } catch (IOException e2) {
            throw new BuildException("problem opening " + this.srcFile, e2);
        }
    }
}
