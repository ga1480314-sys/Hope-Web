package org.apache.tools.ant.taskdefs.optional.jlink;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.Paths;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.Vector;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipException;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;
import org.apache.commons.lang3.ClassUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class jlink {
    private static final int BUFFER_SIZE = 8192;
    private static final int VECTOR_INIT_SIZE = 10;
    private String outfile = null;
    private List<String> mergefiles = new Vector(10);
    private List<String> addfiles = new Vector(10);
    private boolean compression = false;
    byte[] buffer = new byte[8192];

    public void setOutfile(String str) {
        if (str == null) {
            return;
        }
        this.outfile = str;
    }

    public void addMergeFile(String str) {
        if (str == null) {
            return;
        }
        this.mergefiles.add(str);
    }

    public void addAddFile(String str) {
        if (str == null) {
            return;
        }
        this.addfiles.add(str);
    }

    public void addMergeFiles(String... strArr) {
        if (strArr == null) {
            return;
        }
        for (String str : strArr) {
            addMergeFile(str);
        }
    }

    public void addAddFiles(String... strArr) {
        if (strArr == null) {
            return;
        }
        for (String str : strArr) {
            addAddFile(str);
        }
    }

    public void setCompression(boolean z) {
        this.compression = z;
    }

    public void link() throws Exception {
        ZipOutputStream zipOutputStream = new ZipOutputStream(Files.newOutputStream(Paths.get(this.outfile, new String[0]), new OpenOption[0]));
        try {
            if (this.compression) {
                zipOutputStream.setMethod(8);
                zipOutputStream.setLevel(-1);
            } else {
                zipOutputStream.setMethod(0);
            }
            for (String str : this.mergefiles) {
                File file = new File(str);
                if (file.getName().endsWith(".jar") || file.getName().endsWith(".zip")) {
                    mergeZipJarContents(zipOutputStream, file);
                } else {
                    addAddFile(str);
                }
            }
            Iterator<String> it = this.addfiles.iterator();
            while (it.hasNext()) {
                File file2 = new File(it.next());
                if (file2.isDirectory()) {
                    addDirContents(zipOutputStream, file2, file2.getName() + FastIgnoreRule.PATH_SEPARATOR, this.compression);
                } else {
                    addFile(zipOutputStream, file2, "", this.compression);
                }
            }
            zipOutputStream.close();
        } catch (Throwable th) {
            try {
                zipOutputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static void main(String[] strArr) {
        if (strArr.length < 2) {
            System.out.println("usage: jlink output input1 ... inputN");
            System.exit(1);
        }
        jlink jlinkVar = new jlink();
        jlinkVar.setOutfile(strArr[0]);
        for (int i = 1; i < strArr.length; i++) {
            jlinkVar.addMergeFile(strArr[i]);
        }
        try {
            jlinkVar.link();
        } catch (Exception e) {
            System.err.print(e.getMessage());
        }
    }

    private void mergeZipJarContents(ZipOutputStream zipOutputStream, File file) throws IOException {
        if (file.exists()) {
            ZipFile zipFile = new ZipFile(file);
            try {
                Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
                while (enumerationEntries.hasMoreElements()) {
                    ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                    if (zipEntryNextElement.getName().indexOf("META-INF") < 0) {
                        try {
                            zipOutputStream.putNextEntry(processEntry(zipFile, zipEntryNextElement));
                            InputStream inputStream = zipFile.getInputStream(zipEntryNextElement);
                            try {
                                int length = this.buffer.length;
                                while (true) {
                                    int i = inputStream.read(this.buffer, 0, length);
                                    if (i <= 0) {
                                        break;
                                    } else {
                                        zipOutputStream.write(this.buffer, 0, i);
                                    }
                                }
                                zipOutputStream.closeEntry();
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
                        } catch (ZipException e) {
                            if (!e.getMessage().contains("duplicate")) {
                                throw e;
                            }
                        }
                    }
                }
                zipFile.close();
            } catch (Throwable th3) {
                try {
                    zipFile.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
                throw th3;
            }
        }
    }

    private void addDirContents(ZipOutputStream zipOutputStream, File file, String str, boolean z) throws IOException {
        String[] list = file.list();
        if (list == null || list.length == 0) {
            return;
        }
        for (String str2 : list) {
            File file2 = new File(file, str2);
            if (file2.isDirectory()) {
                addDirContents(zipOutputStream, file2, str + str2 + FastIgnoreRule.PATH_SEPARATOR, z);
            } else {
                addFile(zipOutputStream, file2, str, z);
            }
        }
    }

    private String getEntryName(File file, String str) {
        String name = file.getName();
        if (!name.endsWith(".class")) {
            try {
                InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
                try {
                    String className = ClassNameReader.getClassName(inputStreamNewInputStream);
                    if (className != null) {
                        String str2 = className.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR) + ".class";
                        if (inputStreamNewInputStream != null) {
                            inputStreamNewInputStream.close();
                        }
                        return str2;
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
            } catch (IOException unused) {
            }
        }
        System.out.printf("From %1$s and prefix %2$s, creating entry %2$s%3$s%n", file.getPath(), str, name);
        return str + name;
    }

    private void addFile(ZipOutputStream zipOutputStream, File file, String str, boolean z) throws IOException {
        if (file.exists()) {
            ZipEntry zipEntry = new ZipEntry(getEntryName(file, str));
            zipEntry.setTime(file.lastModified());
            zipEntry.setSize(file.length());
            if (!z) {
                zipEntry.setCrc(calcChecksum(file));
            }
            addToOutputStream(zipOutputStream, Files.newInputStream(file.toPath(), new OpenOption[0]), zipEntry);
        }
    }

    private void addToOutputStream(ZipOutputStream zipOutputStream, InputStream inputStream, ZipEntry zipEntry) throws IOException {
        try {
            zipOutputStream.putNextEntry(zipEntry);
            while (true) {
                int i = inputStream.read(this.buffer);
                if (i > 0) {
                    zipOutputStream.write(this.buffer, 0, i);
                } else {
                    zipOutputStream.closeEntry();
                    inputStream.close();
                    return;
                }
            }
        } catch (ZipException unused) {
            inputStream.close();
        }
    }

    private ZipEntry processEntry(ZipFile zipFile, ZipEntry zipEntry) {
        String name = zipEntry.getName();
        if (!zipEntry.isDirectory() && !name.endsWith(".class")) {
            try {
                InputStream inputStream = zipFile.getInputStream(zipFile.getEntry(name));
                try {
                    String className = ClassNameReader.getClassName(inputStream);
                    if (className != null) {
                        name = className.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR) + ".class";
                    }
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
            } catch (IOException unused) {
            }
        }
        ZipEntry zipEntry2 = new ZipEntry(name);
        zipEntry2.setTime(zipEntry.getTime());
        zipEntry2.setExtra(zipEntry.getExtra());
        zipEntry2.setComment(zipEntry.getComment());
        zipEntry2.setTime(zipEntry.getTime());
        if (this.compression) {
            zipEntry2.setMethod(8);
        } else {
            zipEntry2.setMethod(0);
            zipEntry2.setCrc(zipEntry.getCrc());
            zipEntry2.setSize(zipEntry.getSize());
        }
        return zipEntry2;
    }

    private long calcChecksum(File file) throws IOException {
        return calcChecksum(new BufferedInputStream(Files.newInputStream(file.toPath(), new OpenOption[0])));
    }

    private long calcChecksum(InputStream inputStream) throws IOException {
        CRC32 crc32 = new CRC32();
        int length = this.buffer.length;
        while (true) {
            int i = inputStream.read(this.buffer, 0, length);
            if (i > 0) {
                crc32.update(this.buffer, 0, i);
            } else {
                inputStream.close();
                return crc32.getValue();
            }
        }
    }
}
