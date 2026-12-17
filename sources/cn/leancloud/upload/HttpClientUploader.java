package cn.leancloud.upload;

import cn.leancloud.LCException;
import cn.leancloud.LCFile;
import cn.leancloud.LCLogger;
import cn.leancloud.callback.ProgressCallback;
import cn.leancloud.network.DNSDetoxicant;
import cn.leancloud.utils.LogUtil;
import java.io.IOException;
import java.util.concurrent.TimeUnit;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;

/* JADX INFO: loaded from: classes.dex */
public abstract class HttpClientUploader implements Uploader {
    protected static final int DEFAULT_RETRY_TIMES = 6;
    private static LCLogger logger = LogUtil.getLogger(HttpClientUploader.class);
    protected LCFile avFile;
    private volatile boolean cancelled;
    private OkHttpClient client = new OkHttpClient.Builder().connectTimeout(15, TimeUnit.SECONDS).readTimeout(10, TimeUnit.SECONDS).writeTimeout(10, TimeUnit.SECONDS).dns(new DNSDetoxicant()).build();
    ProgressCallback progressCallback;

    public void interruptImmediately() {
    }

    protected synchronized OkHttpClient getOKHttpClient() {
        return this.client;
    }

    public HttpClientUploader(LCFile lCFile, ProgressCallback progressCallback) {
        this.cancelled = false;
        this.avFile = lCFile;
        this.progressCallback = progressCallback;
        this.cancelled = false;
    }

    protected Response executeWithRetry(Request request, int i) throws LCException {
        if (i > 0 && !isCancelled()) {
            try {
                Response responseExecute = getOKHttpClient().newCall(request).execute();
                return responseExecute.code() / 100 == 2 ? responseExecute : executeWithRetry(request, i - 1);
            } catch (IOException unused) {
                return executeWithRetry(request, i - 1);
            }
        }
        throw new LCException(-1, "Upload File failure");
    }

    @Override // cn.leancloud.upload.Uploader
    public void publishProgress(int i) {
        ProgressCallback progressCallback = this.progressCallback;
        if (progressCallback != null) {
            progressCallback.internalDone(Integer.valueOf(i), null);
        }
    }

    @Override // cn.leancloud.upload.Uploader
    public boolean cancel(boolean z) {
        if (this.cancelled) {
            return false;
        }
        this.cancelled = true;
        if (z) {
            interruptImmediately();
        }
        return true;
    }

    @Override // cn.leancloud.upload.Uploader
    public boolean isCancelled() {
        return this.cancelled;
    }
}
