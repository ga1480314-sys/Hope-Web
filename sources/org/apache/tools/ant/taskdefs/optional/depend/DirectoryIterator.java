package org.apache.tools.ant.taskdefs.optional.depend;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.Collections;
import java.util.Deque;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class DirectoryIterator implements ClassFileIterator {
    private Iterator<File> currentIterator;
    private Deque<Iterator<File>> enumStack = new ArrayDeque();

    public DirectoryIterator(File file, boolean z) throws IOException {
        this.currentIterator = getDirectoryEntries(file).iterator();
    }

    private List<File> getDirectoryEntries(File file) {
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles == null) {
            return Collections.emptyList();
        }
        return Arrays.asList(fileArrListFiles);
    }

    @Override // org.apache.tools.ant.taskdefs.optional.depend.ClassFileIterator
    public ClassFile getNextClassFile() {
        ClassFile classFile = null;
        while (classFile == null) {
            try {
                if (this.currentIterator.hasNext()) {
                    File next = this.currentIterator.next();
                    if (next.isDirectory()) {
                        this.enumStack.push(this.currentIterator);
                        this.currentIterator = getDirectoryEntries(next).iterator();
                    } else {
                        InputStream inputStreamNewInputStream = Files.newInputStream(next.toPath(), new OpenOption[0]);
                        try {
                            if (next.getName().endsWith(".class")) {
                                classFile = new ClassFile();
                                classFile.read(inputStreamNewInputStream);
                            }
                            if (inputStreamNewInputStream != null) {
                                inputStreamNewInputStream.close();
                            }
                        } catch (Throwable th) {
                            if (inputStreamNewInputStream != null) {
                                try {
                                    inputStreamNewInputStream.close();
                                } catch (Throwable th2) {
                                    th.addSuppressed(th2);
                                }
                            }
                            throw th;
                        }
                    }
                } else {
                    if (this.enumStack.isEmpty()) {
                        break;
                    }
                    this.currentIterator = this.enumStack.pop();
                }
            } catch (IOException unused) {
                return null;
            }
        }
        return classFile;
    }
}
