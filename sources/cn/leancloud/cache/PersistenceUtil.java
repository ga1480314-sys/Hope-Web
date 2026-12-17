package cn.leancloud.cache;

import cn.leancloud.LCLogger;
import cn.leancloud.utils.LogUtil;
import cn.leancloud.utils.StringUtil;
import java.io.BufferedInputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: loaded from: classes.dex */
public class PersistenceUtil {
    public static final int MAX_FILE_BUF_SIZE = 2097152;
    private ConcurrentMap<String, ReentrantReadWriteLock> fileLocks = new ConcurrentHashMap();
    private static final LCLogger gLogger = LogUtil.getLogger(PersistenceUtil.class);
    private static PersistenceUtil INSTANCE = new PersistenceUtil();

    private PersistenceUtil() {
    }

    public static PersistenceUtil sharedInstance() {
        return INSTANCE;
    }

    public ReentrantReadWriteLock getLock(String str) {
        ReentrantReadWriteLock reentrantReadWriteLock = this.fileLocks.get(str);
        if (reentrantReadWriteLock != null) {
            return reentrantReadWriteLock;
        }
        ReentrantReadWriteLock reentrantReadWriteLock2 = new ReentrantReadWriteLock();
        ReentrantReadWriteLock reentrantReadWriteLockPutIfAbsent = this.fileLocks.putIfAbsent(str, reentrantReadWriteLock2);
        return reentrantReadWriteLockPutIfAbsent != null ? reentrantReadWriteLockPutIfAbsent : reentrantReadWriteLock2;
    }

    public void removeLock(String str) {
        this.fileLocks.remove(str);
    }

    static void closeQuietly(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException e) {
                gLogger.w("failed to close " + closeable + ", cause: " + e.getMessage());
            }
        }
    }

    public boolean saveContentToFile(String str, File file) {
        if (file == null) {
            return false;
        }
        try {
            return saveContentToFile(str.getBytes("utf-8"), file);
        } catch (UnsupportedEncodingException unused) {
            return false;
        }
    }

    public boolean saveContentToFile(byte[] bArr, File file) throws Throwable {
        ReentrantReadWriteLock.WriteLock writeLock = getLock(file.getAbsolutePath()).writeLock();
        if (writeLock.tryLock()) {
            LCLogger lCLogger = gLogger;
            lCLogger.d("obtained writeLock for file: " + file.getAbsolutePath());
            FileOutputStream fileOutputStream = null;
            try {
                FileOutputStream fileOutputStream2 = new FileOutputStream(file, false);
                try {
                    fileOutputStream2.write(bArr);
                    fileOutputStream2.flush();
                    closeQuietly(fileOutputStream2);
                    writeLock.unlock();
                    lCLogger.d("release writeLock for file: " + file.getAbsolutePath());
                    return true;
                } catch (Exception unused) {
                    fileOutputStream = fileOutputStream2;
                    if (fileOutputStream != null) {
                        closeQuietly(fileOutputStream);
                    }
                    writeLock.unlock();
                    gLogger.d("release writeLock for file: " + file.getAbsolutePath());
                    return false;
                } catch (Throwable th) {
                    th = th;
                    fileOutputStream = fileOutputStream2;
                    if (fileOutputStream != null) {
                        closeQuietly(fileOutputStream);
                    }
                    writeLock.unlock();
                    gLogger.d("release writeLock for file: " + file.getAbsolutePath());
                    throw th;
                }
            } catch (Exception unused2) {
            } catch (Throwable th2) {
                th = th2;
            }
        } else {
            gLogger.w("failed to lock writeLocker, skip save content to file:" + file.getAbsolutePath());
            return true;
        }
    }

    public String readContentFromFile(File file) throws Throwable {
        byte[] contentBytesFromFile = readContentBytesFromFile(file);
        return (contentBytesFromFile == null || contentBytesFromFile.length < 1) ? "" : StringUtil.stringFromBytes(contentBytesFromFile);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r6v1, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r6v2 */
    /* JADX WARN: Type inference failed for: r6v4, types: [java.io.Closeable] */
    public byte[] readContentBytesFromFile(File file) throws Throwable {
        Throwable th;
        BufferedInputStream bufferedInputStream;
        IOException e;
        if (file == null || !file.exists() || !file.isFile()) {
            return null;
        }
        ReentrantReadWriteLock.ReadLock lock = getLock(file.getAbsolutePath()).readLock();
        if (lock.tryLock()) {
            LCLogger lCLogger = gLogger;
            ?? sb = new StringBuilder("obtained read lock for file: ");
            ?? absolutePath = file.getAbsolutePath();
            lCLogger.d(sb.append(absolutePath).toString());
            try {
                try {
                    int length = (int) file.length();
                    byte[] bArr = new byte[length];
                    bufferedInputStream = new BufferedInputStream(new FileInputStream(file), 8192);
                    int i = 0;
                    while (i < length) {
                        try {
                            int i2 = bufferedInputStream.read(bArr, i, length - i);
                            if (i2 > 0) {
                                i += i2;
                            }
                        } catch (IOException e2) {
                            e = e2;
                            LCLogger lCLogger2 = gLogger;
                            lCLogger2.w(e);
                            closeQuietly(bufferedInputStream);
                            lock.unlock();
                            lCLogger2.d("release read lock for file: " + file.getAbsolutePath());
                            return new byte[0];
                        }
                    }
                    closeQuietly(bufferedInputStream);
                    lock.unlock();
                    gLogger.d("release read lock for file: " + file.getAbsolutePath());
                    return bArr;
                } catch (Throwable th2) {
                    th = th2;
                    closeQuietly(absolutePath);
                    lock.unlock();
                    gLogger.d("release read lock for file: " + file.getAbsolutePath());
                    throw th;
                }
            } catch (IOException e3) {
                bufferedInputStream = null;
                e = e3;
            } catch (Throwable th3) {
                absolutePath = 0;
                th = th3;
                closeQuietly(absolutePath);
                lock.unlock();
                gLogger.d("release read lock for file: " + file.getAbsolutePath());
                throw th;
            }
        } else {
            gLogger.w("failed to lock readLocker, return empty result.");
        }
        return new byte[0];
    }

    public boolean deleteFile(String str) {
        return deleteFile(new File(str));
    }

    public boolean forceDeleteFile(File file) {
        if (file == null || !file.exists()) {
            return false;
        }
        return file.delete();
    }

    public boolean deleteFile(File file) {
        if (file == null || !file.exists()) {
            return false;
        }
        ReentrantReadWriteLock.WriteLock writeLock = getLock(file.getAbsolutePath()).writeLock();
        if (writeLock.tryLock()) {
            boolean zDelete = file.delete();
            writeLock.unlock();
            gLogger.d("succeed to obtain writeLock, and delete file: " + file.getAbsolutePath() + ", ret: " + zDelete);
            return zDelete;
        }
        gLogger.w("failed to lock writeLocker, skip to delete file:" + file.getAbsolutePath());
        return false;
    }

    public boolean saveFileToLocal(String str, File file) throws Throwable {
        FileOutputStream fileOutputStream;
        FileOutputStream fileOutputStream2;
        ReentrantReadWriteLock.WriteLock writeLock = getLock(str).writeLock();
        boolean z = false;
        if (writeLock.tryLock()) {
            InputStream inputStream = null;
            outputStreamForFile = null;
            FileOutputStream outputStreamForFile = null;
            InputStream inputStream2 = null;
            try {
                InputStream inputStreamFromFile = getInputStreamFromFile(file);
                try {
                    outputStreamForFile = getOutputStreamForFile(new File(str), false);
                    byte[] bArr = new byte[2097152];
                    if (inputStreamFromFile != null && outputStreamForFile != null) {
                        while (true) {
                            int i = inputStreamFromFile.read(bArr);
                            if (i == -1) {
                                break;
                            }
                            outputStreamForFile.write(bArr, 0, i);
                        }
                        z = true;
                    }
                    if (inputStreamFromFile != null) {
                        closeQuietly(inputStreamFromFile);
                    }
                    if (outputStreamForFile != null) {
                        closeQuietly(outputStreamForFile);
                    }
                } catch (Exception unused) {
                    fileOutputStream2 = outputStreamForFile;
                    inputStream2 = inputStreamFromFile;
                    if (inputStream2 != null) {
                        closeQuietly(inputStream2);
                    }
                    if (fileOutputStream2 != null) {
                        closeQuietly(fileOutputStream2);
                    }
                } catch (Throwable th) {
                    th = th;
                    FileOutputStream fileOutputStream3 = outputStreamForFile;
                    inputStream = inputStreamFromFile;
                    fileOutputStream = fileOutputStream3;
                    if (inputStream != null) {
                        closeQuietly(inputStream);
                    }
                    if (fileOutputStream != null) {
                        closeQuietly(fileOutputStream);
                    }
                    throw th;
                }
            } catch (Exception unused2) {
                fileOutputStream2 = null;
            } catch (Throwable th2) {
                th = th2;
                fileOutputStream = null;
            }
            writeLock.unlock();
        } else {
            gLogger.w("failed to lock writeLocker, skip save content to file:" + str);
        }
        return z;
    }

    public static FileOutputStream getOutputStreamForFile(File file, boolean z) throws IOException {
        if (file == null) {
            return null;
        }
        return new FileOutputStream(file, z);
    }

    public static InputStream getInputStreamFromFile(File file) throws IOException {
        if (file != null && file.exists() && file.isFile()) {
            return new BufferedInputStream(new FileInputStream(file), 8192);
        }
        return null;
    }

    public static List<File> listFiles(String str) {
        File[] fileArrListFiles;
        ArrayList arrayList = new ArrayList();
        File file = new File(str);
        if (file.exists() && file.isDirectory() && (fileArrListFiles = file.listFiles()) != null) {
            for (File file2 : fileArrListFiles) {
                if (file2.isFile()) {
                    arrayList.add(file2);
                }
            }
        }
        return arrayList;
    }

    public void clearDir(String str, long j) {
        File[] fileArrListFiles;
        File file = new File(str);
        if (file.exists() && file.isDirectory() && (fileArrListFiles = file.listFiles()) != null) {
            for (File file2 : fileArrListFiles) {
                if (file2.isFile()) {
                    if (file2.lastModified() < j) {
                        if (deleteFile(file2)) {
                            gLogger.d("succeed to delete file: " + file2.getAbsolutePath());
                        } else {
                            gLogger.d("failed to delete file: " + file2.getAbsolutePath());
                        }
                    } else {
                        gLogger.d("skip cache file: " + file2.getAbsolutePath());
                    }
                } else if (file2.isDirectory()) {
                    clearDir(file2.getAbsolutePath(), j);
                }
            }
        }
    }
}
