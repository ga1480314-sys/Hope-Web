package cn.leancloud.upload;

import cn.leancloud.LCException;
import cn.leancloud.LCFile;
import cn.leancloud.callback.ProgressCallback;
import cn.leancloud.utils.FileUtil;
import java.io.IOException;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import okhttp3.Call;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;

/* JADX INFO: loaded from: classes.dex */
class S3Uploader extends HttpClientUploader {
    private static String DEFAULT_HEADER_CACHE_CONTROL = "Cache-Control";
    private static String DEFAULT_HEADER_CACHE_CONTROL_VALUE = "public, max-age=31536000";
    private static final int DEFAULT_MAX_WRITE_TIMEOUT = 240;
    private static final int DEFAULT_MIN_UPLOAD_RATE = 51200;
    private static final int DEFAULT_MIN_WRITE_TIMEOUT = 30;
    private static int writeTimeout;
    private Call call;
    private int retryTimes;
    private String uploadUrl;

    S3Uploader(LCFile lCFile, String str, ProgressCallback progressCallback) {
        super(lCFile, progressCallback);
        this.retryTimes = 6;
        this.uploadUrl = str;
    }

    @Override // cn.leancloud.upload.Uploader
    public LCException execute() {
        try {
            return executeWithRetry(this.avFile.getData());
        } catch (Exception e) {
            return new LCException(e.getCause());
        }
    }

    private LCException executeWithRetry(byte[] bArr) {
        if (bArr == null || bArr.length <= 0) {
            return null;
        }
        OkHttpClient.Builder builderNewBuilder = getOKHttpClient().newBuilder();
        int writeTimeoutByLength = writeTimeout;
        if (writeTimeoutByLength <= 0) {
            writeTimeoutByLength = getWriteTimeoutByLength(bArr.length);
        }
        builderNewBuilder.writeTimeout(writeTimeoutByLength, TimeUnit.SECONDS);
        OkHttpClient okHttpClientBuild = builderNewBuilder.build();
        try {
            String fileMimeType = FileUtil.getFileMimeType(this.avFile);
            Request.Builder builder = new Request.Builder();
            builder.url(this.uploadUrl);
            builder.put(RequestBody.create(MediaType.parse(fileMimeType), bArr));
            builder.addHeader("Content-Type", fileMimeType);
            if (!FileUploader.UPLOAD_HEADERS.containsKey(DEFAULT_HEADER_CACHE_CONTROL)) {
                builder.addHeader(DEFAULT_HEADER_CACHE_CONTROL, DEFAULT_HEADER_CACHE_CONTROL_VALUE);
            }
            for (Map.Entry<String, String> entry : FileUploader.UPLOAD_HEADERS.entrySet()) {
                builder.addHeader(entry.getKey(), entry.getValue());
            }
            Call callNewCall = okHttpClientBuild.newCall(builder.build());
            this.call = callNewCall;
            Response responseExecute = callNewCall.execute();
            if (2 == responseExecute.code() / 100) {
                return null;
            }
            int i = this.retryTimes;
            if (i > 0) {
                this.retryTimes = i - 1;
                executeWithRetry(bArr);
                return null;
            }
            return new LCException(-1, "upload file failure:" + responseExecute.code());
        } catch (IOException e) {
            int i2 = this.retryTimes;
            if (i2 > 0) {
                this.retryTimes = i2 - 1;
                return executeWithRetry(bArr);
            }
            return new LCException(e.getCause());
        }
    }

    private int getWriteTimeoutByLength(int i) {
        int i2 = i / DEFAULT_MIN_UPLOAD_RATE;
        int i3 = 30;
        if (i2 >= 30) {
            i3 = DEFAULT_MAX_WRITE_TIMEOUT;
            if (i2 <= DEFAULT_MAX_WRITE_TIMEOUT) {
                return i2;
            }
        }
        return i3;
    }

    public static void setWriteTimeout(int i) throws LCException {
        if (i <= 0) {
            throw new LCException(new IllegalArgumentException("Timeout too small"));
        }
        if (i > 3600) {
            throw new LCException(new IllegalArgumentException("Timeout too large"));
        }
        writeTimeout = i;
    }
}
