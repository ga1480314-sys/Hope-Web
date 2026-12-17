package com.venter.hopweb.u;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/* JADX INFO: loaded from: classes2.dex */
public class ZipUtil {
    private static final int BUFFER_SIZE = 2048;

    public static void toZip(String str, OutputStream outputStream, boolean z) throws Exception {
        ZipOutputStream zipOutputStream = null;
        try {
            try {
                ZipOutputStream zipOutputStream2 = new ZipOutputStream(outputStream);
                try {
                    compress(new File(str), zipOutputStream2, null, z);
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
        byte[] bArr = new byte[2048];
        try {
            if (file.isFile()) {
                zipOutputStream.putNextEntry(new ZipEntry(str));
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
                            compress(file2, zipOutputStream, (str == null ? "" : str + "/") + file2.getName(), z);
                        } else {
                            compress(file2, zipOutputStream, file2.getName(), z);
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
}
