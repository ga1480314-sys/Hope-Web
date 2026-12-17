package org.apache.tools.ant.taskdefs.optional.extension;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import java.util.function.Supplier;
import java.util.jar.JarFile;
import java.util.jar.Manifest;
import java.util.stream.Collectors;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.FileSet;

/* JADX INFO: loaded from: classes2.dex */
public final class ExtensionUtil {
    public static /* synthetic */ ArrayList $r8$lambda$E2McIAGPWBO62AkYPcfatUmDGDA() {
        return new ArrayList();
    }

    private ExtensionUtil() {
    }

    static ArrayList<Extension> toExtensions(List<? extends ExtensionAdapter> list) throws BuildException {
        return (ArrayList) list.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.extension.ExtensionUtil$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((ExtensionAdapter) obj).toExtension();
            }
        }).collect(Collectors.toCollection(new Supplier() { // from class: org.apache.tools.ant.taskdefs.optional.extension.ExtensionUtil$$ExternalSyntheticLambda1
            @Override // java.util.function.Supplier
            public final Object get() {
                return ExtensionUtil.$r8$lambda$E2McIAGPWBO62AkYPcfatUmDGDA();
            }
        }));
    }

    static void extractExtensions(Project project, List<Extension> list, List<FileSet> list2) throws BuildException {
        if (list2.isEmpty()) {
            return;
        }
        Collections.addAll(list, getExtensions(project, list2));
    }

    private static Extension[] getExtensions(Project project, List<FileSet> list) throws BuildException {
        boolean zIsIncludeImpl;
        boolean zIsIncludeURL;
        ArrayList arrayList = new ArrayList();
        Iterator<FileSet> it = list.iterator();
        while (true) {
            if (it.hasNext()) {
                FileSet next = it.next();
                if (next instanceof LibFileSet) {
                    LibFileSet libFileSet = (LibFileSet) next;
                    zIsIncludeImpl = libFileSet.isIncludeImpl();
                    zIsIncludeURL = libFileSet.isIncludeURL();
                } else {
                    zIsIncludeImpl = true;
                    zIsIncludeURL = true;
                }
                DirectoryScanner directoryScanner = next.getDirectoryScanner(project);
                File basedir = directoryScanner.getBasedir();
                for (String str : directoryScanner.getIncludedFiles()) {
                    loadExtensions(new File(basedir, str), arrayList, zIsIncludeImpl, zIsIncludeURL);
                }
            } else {
                return (Extension[]) arrayList.toArray(new Extension[0]);
            }
        }
    }

    private static void loadExtensions(File file, List<Extension> list, boolean z, boolean z2) throws BuildException {
        try {
            JarFile jarFile = new JarFile(file);
            try {
                for (Extension extension : Extension.getAvailable(jarFile.getManifest())) {
                    addExtension(list, extension, z, z2);
                }
                jarFile.close();
            } catch (Throwable th) {
                try {
                    jarFile.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Exception e) {
            throw new BuildException(e.getMessage(), e);
        }
    }

    private static void addExtension(List<Extension> list, Extension extension, boolean z, boolean z2) {
        if (!z2 && extension.getImplementationURL() != null) {
            extension = new Extension(extension.getExtensionName(), extension.getSpecificationVersion().toString(), extension.getSpecificationVendor(), extension.getImplementationVersion().toString(), extension.getImplementationVendor(), extension.getImplementationVendorID(), null);
        }
        boolean z3 = (extension.getImplementationURL() == null && extension.getImplementationVersion() == null && extension.getImplementationVendorID() == null && extension.getImplementationVendor() == null) ? false : true;
        if (!z && z3) {
            extension = new Extension(extension.getExtensionName(), extension.getSpecificationVersion().toString(), extension.getSpecificationVendor(), null, null, null, extension.getImplementationURL());
        }
        list.add(extension);
    }

    static Manifest getManifest(File file) throws BuildException {
        try {
            JarFile jarFile = new JarFile(file);
            try {
                Manifest manifest = jarFile.getManifest();
                if (manifest == null) {
                    throw new BuildException("%s doesn't have a MANIFEST", file);
                }
                jarFile.close();
                return manifest;
            } catch (Throwable th) {
                try {
                    jarFile.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException(e.getMessage(), e);
        }
        throw new BuildException(e.getMessage(), e);
    }
}
