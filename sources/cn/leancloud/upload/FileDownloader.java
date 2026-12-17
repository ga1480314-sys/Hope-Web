package cn.leancloud.upload;

import cn.leancloud.LCException;
import cn.leancloud.LCLogger;
import cn.leancloud.cache.PersistenceUtil;
import cn.leancloud.utils.LogUtil;
import cn.leancloud.utils.StringUtil;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.FileAlreadyExistsException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.locks.ReentrantReadWriteLock;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;

/* JADX INFO: loaded from: classes.dex */
public class FileDownloader {
    private static final int READ_BUF_SIZE = 8192;
    private static final LCLogger gLogger = LogUtil.getLogger(FileDownloader.class);

    public LCException execute(String str, File file) {
        if (StringUtil.isEmpty(str)) {
            return new LCException(new IllegalArgumentException("url is null"));
        }
        if (file.exists()) {
            return new LCException(new FileAlreadyExistsException("local file already existed."));
        }
        return downloadFileFromNetwork(str, file);
    }

    private OkHttpClient createHttpClient() {
        return new OkHttpClient.Builder().connectTimeout(15L, TimeUnit.SECONDS).readTimeout(10L, TimeUnit.SECONDS).writeTimeout(10L, TimeUnit.SECONDS).build();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v15 */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v2, types: [okhttp3.Response] */
    /* JADX WARN: Type inference failed for: r1v22 */
    /* JADX WARN: Type inference failed for: r1v23 */
    /* JADX WARN: Type inference failed for: r1v24 */
    /* JADX WARN: Type inference failed for: r1v3, types: [okhttp3.Response] */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    private LCException downloadFileFromNetwork(String str, File file) throws Throwable {
        LCException lCException;
        LCException lCException2;
        String str2;
        Request.Builder builder = new Request.Builder();
        builder.url(str);
        ?? r1 = 0;
        lCException = null;
        LCException lCException3 = null;
        fileOutputStream = null;
        FileOutputStream fileOutputStream = null;
        r1 = 0;
        try {
            try {
                Response responseExecute = createHttpClient().newCall(builder.build()).execute();
                try {
                    try {
                        int iCode = responseExecute.code();
                        if (responseExecute.body() == null) {
                            str2 = "response body is invalid";
                            lCException2 = new LCException(iCode, "response body is invalid");
                            gLogger.w(lCException2);
                        } else {
                            InputStream inputStreamByteStream = responseExecute.body().byteStream();
                            if (iCode / 100 == 2 && inputStreamByteStream != null) {
                                byte[] bArr = new byte[8192];
                                ReentrantReadWriteLock.WriteLock writeLock = PersistenceUtil.sharedInstance().getLock(file.getAbsolutePath()).writeLock();
                                if (writeLock.tryLock()) {
                                    try {
                                        FileOutputStream fileOutputStream2 = new FileOutputStream(file, false);
                                        try {
                                            for (int i = inputStreamByteStream.read(bArr); i > 0; i = inputStreamByteStream.read(bArr)) {
                                                fileOutputStream2.write(bArr, 0, i);
                                            }
                                            try {
                                                inputStreamByteStream.close();
                                            } catch (IOException unused) {
                                            }
                                            try {
                                                fileOutputStream2.close();
                                            } catch (IOException unused2) {
                                            }
                                            writeLock.unlock();
                                        } catch (Exception e) {
                                            e = e;
                                            fileOutputStream = fileOutputStream2;
                                            gLogger.w(e);
                                            LCException lCException4 = new LCException(e);
                                            try {
                                                inputStreamByteStream.close();
                                            } catch (IOException unused3) {
                                            }
                                            if (fileOutputStream != null) {
                                                try {
                                                    fileOutputStream.close();
                                                } catch (IOException unused4) {
                                                }
                                            }
                                            writeLock.unlock();
                                            lCException3 = lCException4;
                                        } catch (Throwable th) {
                                            th = th;
                                            fileOutputStream = fileOutputStream2;
                                            try {
                                                inputStreamByteStream.close();
                                            } catch (IOException unused5) {
                                            }
                                            if (fileOutputStream != null) {
                                                try {
                                                    fileOutputStream.close();
                                                } catch (IOException unused6) {
                                                }
                                            }
                                            writeLock.unlock();
                                            throw th;
                                        }
                                    } catch (Exception e2) {
                                        e = e2;
                                    }
                                } else {
                                    gLogger.w("failed to lock writeLocker, skip to save network streaming to local cache.");
                                }
                                lCException = lCException3;
                                r1 = lCException3;
                            } else {
                                LCException lCException5 = new LCException(iCode, "status code is invalid");
                                gLogger.w(lCException5);
                                r1 = "status code is invalid";
                                lCException = lCException5;
                            }
                        }
                        if (responseExecute != null) {
                            r1 = str2;
                            lCException = lCException2;
                            responseExecute.close();
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        r1 = responseExecute;
                        if (r1 != 0) {
                            r1.close();
                        }
                        throw th;
                    }
                } catch (IOException e3) {
                    e = e3;
                    r1 = responseExecute;
                    LCException lCException6 = new LCException(e);
                    if (r1 != 0) {
                        r1.close();
                    }
                    lCException = lCException6;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (IOException e4) {
            e = e4;
        }
        r1 = str2;
        lCException = lCException2;
        return lCException;
    }
}
