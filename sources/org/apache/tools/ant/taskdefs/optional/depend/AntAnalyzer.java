package org.apache.tools.ant.taskdefs.optional.depend;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.Paths;
import java.util.Collections;
import java.util.HashSet;
import java.util.Objects;
import java.util.Set;
import java.util.Vector;
import java.util.function.Predicate;
import java.util.stream.Stream;
import org.apache.commons.lang3.ClassUtils;
import org.apache.tools.ant.taskdefs.Sync$MyCopy$$ExternalSyntheticLambda1;
import org.apache.tools.ant.types.resources.ZipResource;
import org.apache.tools.ant.util.depend.AbstractAnalyzer;
import org.apache.tools.zip.ZipFile;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class AntAnalyzer extends AbstractAnalyzer {
    @Override // org.apache.tools.ant.util.depend.AbstractAnalyzer
    protected boolean supportsFileDependencies() {
        return true;
    }

    @Override // org.apache.tools.ant.util.depend.AbstractAnalyzer
    protected void determineDependencies(Vector<File> vector, Vector<String> vector2) {
        File classContainer;
        InputStream zipEntryStream;
        final HashSet hashSet = new HashSet();
        HashSet hashSet2 = new HashSet();
        HashSet<String> hashSet3 = new HashSet(Collections.list(getRootClasses()));
        HashSet hashSet4 = new HashSet();
        int i = isClosureRequired() ? 1000 : 1;
        int i2 = 0;
        while (!hashSet3.isEmpty()) {
            int i3 = i2 + 1;
            if (i2 >= i) {
                break;
            }
            hashSet4.clear();
            for (String str : hashSet3) {
                hashSet.add(str);
                try {
                    classContainer = getClassContainer(str);
                } catch (IOException unused) {
                    classContainer = null;
                }
                if (classContainer != null) {
                    hashSet2.add(classContainer);
                    try {
                        if (classContainer.getName().endsWith(".class")) {
                            zipEntryStream = Files.newInputStream(Paths.get(classContainer.getPath(), new String[0]), new OpenOption[0]);
                        } else {
                            zipEntryStream = ZipResource.getZipEntryStream(new ZipFile(classContainer.getPath(), "UTF-8"), str.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR) + ".class");
                        }
                        InputStream inputStream = zipEntryStream;
                        try {
                            ClassFile classFile = new ClassFile();
                            classFile.read(inputStream);
                            hashSet4.addAll(classFile.getClassRefs());
                            if (inputStream != null) {
                                inputStream.close();
                            }
                        } catch (Throwable th) {
                            if (inputStream != null) {
                                try {
                                    inputStream.close();
                                } catch (Throwable th2) {
                                    th.addSuppressed(th2);
                                }
                            }
                            throw th;
                        }
                    } catch (IOException unused2) {
                    }
                }
            }
            hashSet3.clear();
            Stream streamFilter = hashSet4.stream().filter(new Predicate() { // from class: org.apache.tools.ant.taskdefs.optional.depend.AntAnalyzer$$ExternalSyntheticLambda0
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return AntAnalyzer.lambda$determineDependencies$0(hashSet, (String) obj);
                }
            });
            Objects.requireNonNull(hashSet3);
            streamFilter.forEach(new Sync$MyCopy$$ExternalSyntheticLambda1(hashSet3));
            i2 = i3;
        }
        hashSet.addAll(hashSet4);
        vector.removeAllElements();
        vector.addAll(hashSet2);
        vector2.removeAllElements();
        vector2.addAll(hashSet);
    }

    static /* synthetic */ boolean lambda$determineDependencies$0(Set set, String str) {
        return !set.contains(str);
    }
}
