package com.venter.venterweaver;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.zip.CRC32;
import org.apache.tools.zip.ZipEntry;
import org.apache.tools.zip.ZipOutputStream;

/* JADX INFO: loaded from: classes2.dex */
public class ZipUtil {
    private static final int BUFFER_SIZE = 2048;

    public static void toZip(String str, OutputStream outputStream, boolean z) throws Exception {
        toZip(str, outputStream, z, null, null);
    }

    public static void toZip(String str, OutputStream outputStream, boolean z, ArrayList<File> arrayList, ArrayList<File> arrayList2) throws Exception {
        ZipOutputStream zipOutputStream = null;
        try {
            try {
                ZipOutputStream zipOutputStream2 = new ZipOutputStream(outputStream);
                try {
                    compress(new File(str), zipOutputStream2, null, z, arrayList, arrayList2);
                    try {
                        zipOutputStream2.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                        throw new Exception(e);
                    }
                } catch (Exception e2) {
                    e = e2;
                    zipOutputStream = zipOutputStream2;
                    e.printStackTrace();
                    throw new Exception(e);
                } catch (Throwable th) {
                    th = th;
                    zipOutputStream = zipOutputStream2;
                    if (zipOutputStream != null) {
                        try {
                            zipOutputStream.close();
                        } catch (IOException e3) {
                            e3.printStackTrace();
                            throw new Exception(e3);
                        }
                    }
                    throw th;
                }
            } catch (Exception e4) {
                e = e4;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public static void toZip(List<File> list, OutputStream outputStream) throws Exception {
        ZipOutputStream zipOutputStream = null;
        try {
            try {
                ZipOutputStream zipOutputStream2 = new ZipOutputStream(outputStream);
                try {
                    for (File file : list) {
                        byte[] bArr = new byte[2048];
                        zipOutputStream2.putNextEntry(new ZipEntry(file.getName()));
                        FileInputStream fileInputStream = new FileInputStream(file);
                        while (true) {
                            int i = fileInputStream.read(bArr);
                            if (i != -1) {
                                zipOutputStream2.write(bArr, 0, i);
                            }
                        }
                        zipOutputStream2.closeEntry();
                        fileInputStream.close();
                    }
                    try {
                        zipOutputStream2.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                        throw new Exception(e);
                    }
                } catch (Exception e2) {
                    e = e2;
                    e.printStackTrace();
                    throw new Exception(e);
                } catch (Throwable th) {
                    th = th;
                    zipOutputStream = zipOutputStream2;
                    if (zipOutputStream != null) {
                        try {
                            zipOutputStream.close();
                        } catch (IOException e3) {
                            e3.printStackTrace();
                            throw new Exception(e3);
                        }
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Exception e4) {
            e = e4;
        }
    }

    public static void toZip(File[] fileArr, OutputStream outputStream) throws Exception {
        ZipOutputStream zipOutputStream = null;
        try {
            try {
                ZipOutputStream zipOutputStream2 = new ZipOutputStream(outputStream);
                try {
                    for (File file : fileArr) {
                        byte[] bArr = new byte[2048];
                        zipOutputStream2.putNextEntry(new ZipEntry(file.getName()));
                        FileInputStream fileInputStream = new FileInputStream(file);
                        while (true) {
                            int i = fileInputStream.read(bArr);
                            if (i == -1) {
                                break;
                            } else {
                                zipOutputStream2.write(bArr, 0, i);
                            }
                        }
                        zipOutputStream2.closeEntry();
                        fileInputStream.close();
                    }
                    try {
                        zipOutputStream2.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                        throw new Exception(e);
                    }
                } catch (Exception e2) {
                    e = e2;
                    zipOutputStream = zipOutputStream2;
                    e.printStackTrace();
                    throw new Exception(e);
                } catch (Throwable th) {
                    th = th;
                    zipOutputStream = zipOutputStream2;
                    if (zipOutputStream != null) {
                        try {
                            zipOutputStream.close();
                        } catch (IOException e3) {
                            e3.printStackTrace();
                            throw new Exception(e3);
                        }
                    }
                    throw th;
                }
            } catch (Exception e4) {
                e = e4;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    private static void compress(File file, ZipOutputStream zipOutputStream, String str, boolean z) throws Exception {
        compress(file, zipOutputStream, str, z, null, null);
    }

    private static void compress(File file, ZipOutputStream zipOutputStream, String str, boolean z, ArrayList<File> arrayList, ArrayList<File> arrayList2) throws Exception {
        boolean z2;
        if (arrayList != null) {
            Iterator<File> it = arrayList.iterator();
            while (it.hasNext()) {
                if (file.getPath().equals(it.next().getPath())) {
                    return;
                }
            }
        }
        if (arrayList2 == null) {
            z2 = false;
            break;
        }
        Iterator<File> it2 = arrayList2.iterator();
        while (true) {
            if (it2.hasNext()) {
                if (file.getPath().equals(it2.next().getPath())) {
                    z2 = true;
                    break;
                }
            } else {
                z2 = false;
                break;
            }
        }
        byte[] bArr = new byte[2048];
        try {
            if (file.isFile()) {
                ZipEntry zipEntry = new ZipEntry(str);
                if (z2) {
                    zipEntry.setMethod(0);
                    zipEntry.setSize(file.length());
                    zipEntry.setCompressedSize(-1L);
                    zipEntry.setCrc(calculateCrc(file).getValue());
                }
                zipOutputStream.putNextEntry(zipEntry);
                FileInputStream fileInputStream = new FileInputStream(file);
                while (true) {
                    int i = fileInputStream.read(bArr);
                    if (i != -1) {
                        zipOutputStream.write(bArr, 0, i);
                    } else {
                        fileInputStream.close();
                        return;
                    }
                }
            } else {
                File[] fileArrListFiles = file.listFiles();
                String str2 = "";
                if (fileArrListFiles != null && fileArrListFiles.length != 0) {
                    for (File file2 : fileArrListFiles) {
                        if (z) {
                            compress(file2, zipOutputStream, (str == null ? "" : str + "/") + file2.getName(), true, arrayList, arrayList2);
                        } else {
                            compress(file2, zipOutputStream, file2.getName(), false, arrayList, arrayList2);
                        }
                    }
                    return;
                }
                if (z) {
                    if (str != null) {
                        str2 = str + "/";
                    }
                    zipOutputStream.putNextEntry(new ZipEntry(str2));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            throw new Exception(e);
        }
    }

    private static CRC32 calculateCrc(File file) throws IOException {
        CRC32 crc32 = new CRC32();
        int length = (int) file.length();
        FileInputStream fileInputStream = new FileInputStream(file);
        int i = 10485760;
        int i2 = (length / 10485760) + 1;
        for (int i3 = 0; i3 < i2; i3++) {
            int i4 = i2 - 1;
            if (i3 == i4) {
                i = length - (i * i4);
            }
            byte[] bArr = new byte[i];
            fileInputStream.read(bArr, 0, i);
            crc32.update(bArr);
        }
        return crc32;
    }
}
