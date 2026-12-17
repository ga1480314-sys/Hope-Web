package cn.leancloud.upload;

import cn.leancloud.LCException;
import cn.leancloud.LCLogger;
import cn.leancloud.codec.Base64;
import cn.leancloud.json.JSON;
import cn.leancloud.utils.LogUtil;
import cn.leancloud.utils.StringUtil;
import java.util.List;
import java.util.zip.CRC32;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;

/* JADX INFO: loaded from: classes.dex */
class QiniuAccessor {
    static final int BLOCK_SIZE = 4194304;
    static final String DEFAULT_CONTENT_TYPE = "application/octet-stream";
    static final String HEAD_AUTHORIZATION = "Authorization";
    static final String HEAD_CONTENT_LENGTH = "Content-Length";
    static final String HEAD_CONTENT_TYPE = "Content-Type";
    private static LCLogger LOGGER = LogUtil.getLogger(QiniuAccessor.class);
    static final int NONWIFI_CHUNK_SIZE = 65536;
    static final String QINIU_BRICK_UPLOAD_EP = "%s/bput/%s/%d";
    static final String QINIU_CREATE_BLOCK_EP = "%s/mkblk/%d";
    static final String QINIU_HOST = "http://upload.qiniu.com";
    static final String QINIU_MKFILE_EP = "%s/mkfile/%d/key/%s";
    static final String TEXT_CONTENT_TYPE = "text/plain";
    static final int WIFI_CHUNK_SIZE = 262144;
    private OkHttpClient client;
    private String fileKey;
    private String uploadToken;
    private String uploadUrl;

    static class QiniuBlockResponseData {
        private String checksum;
        private long crc32;
        private String ctx;
        private String host;
        private int offset;

        QiniuBlockResponseData() {
        }

        public String getCtx() {
            return this.ctx;
        }

        public void setCtx(String str) {
            this.ctx = str;
        }

        public long getCrc32() {
            return this.crc32;
        }

        public void setCrc32(long j) {
            this.crc32 = j;
        }

        public int getOffset() {
            return this.offset;
        }

        public void setOffset(int i) {
            this.offset = i;
        }

        public String getHost() {
            return this.host;
        }

        public void setHost(String str) {
            this.host = str;
        }

        public String getChecksum() {
            return this.checksum;
        }

        public void setChecksum(String str) {
            this.checksum = str;
        }

        public String toString() {
            return "QiniuBlockResponseData{ctx='" + this.ctx + "', crc32=" + this.crc32 + ", offset=" + this.offset + ", host='" + this.host + "', checksum='" + this.checksum + "'}";
        }
    }

    static class QiniuMKFileResponseData {
        public String hash;
        public String key;

        QiniuMKFileResponseData() {
        }

        public String toString() {
            return "QiniuMKFileResponseData{key='" + this.key + "', hash='" + this.hash + "'}";
        }
    }

    QiniuAccessor(OkHttpClient okHttpClient, String str, String str2, String str3) {
        this.uploadUrl = QINIU_HOST;
        this.client = okHttpClient;
        this.uploadToken = str;
        this.fileKey = str2;
        if (StringUtil.isEmpty(str3)) {
            return;
        }
        this.uploadUrl = str3;
    }

    private static <T> T parseQiniuResponse(Response response, Class<T> cls) throws Exception {
        int iCode = response.code();
        String strMessage = response.message();
        String strHeader = response.header("X-Log");
        if (iCode == 401) {
            throw new Exception("unauthorized to create Qiniu Block");
        }
        if (response.body() == null) {
            throw new Exception("invalid response");
        }
        String strStringFromBytes = StringUtil.stringFromBytes(response.body().bytes());
        try {
            if (iCode / 100 == 2) {
                return (T) JSON.parseObject(strStringFromBytes, cls);
            }
        } catch (Exception e) {
            LOGGER.w(e);
        }
        if (strStringFromBytes.length() > 0) {
            throw new Exception(iCode + ":" + strStringFromBytes);
        }
        if (!StringUtil.isEmpty(strHeader)) {
            throw new Exception(strHeader);
        }
        throw new Exception(strMessage);
    }

    public QiniuBlockResponseData createBlockInQiniu(int i, int i2, byte[] bArr, int i3) {
        try {
            String str = String.format(QINIU_CREATE_BLOCK_EP, this.uploadUrl, Integer.valueOf(i));
            Request.Builder builder = new Request.Builder();
            builder.url(str);
            builder.addHeader("Content-Type", "application/octet-stream");
            builder.addHeader("Content-Length", String.valueOf(i2));
            builder.addHeader("Authorization", "UpToken " + this.uploadToken);
            LOGGER.d("createBlockInQiniu with uploadUrl: " + str);
            return (QiniuBlockResponseData) parseQiniuResponse(this.client.newCall(builder.post(RequestBody.create(MediaType.parse("application/octet-stream"), bArr, 0, i2)).build()).execute(), QiniuBlockResponseData.class);
        } catch (Exception e) {
            int i4 = i3 - 1;
            if (i3 > 0) {
                return createBlockInQiniu(i, i2, bArr, i4);
            }
            LOGGER.w(e);
            return null;
        }
    }

    public QiniuBlockResponseData putFileBlocksToQiniu(QiniuBlockResponseData qiniuBlockResponseData, int i, byte[] bArr, int i2, int i3) {
        try {
            String str = String.format(QINIU_BRICK_UPLOAD_EP, this.uploadUrl, qiniuBlockResponseData.ctx, Integer.valueOf(qiniuBlockResponseData.offset));
            Request.Builder builder = new Request.Builder();
            builder.url(str);
            builder.addHeader("Content-Type", "application/octet-stream");
            builder.addHeader("Content-Length", String.valueOf(i2));
            builder.addHeader("Authorization", "UpToken " + this.uploadToken);
            LOGGER.d("putFileBlocksToQiniu with uploadUrl: " + str);
            QiniuBlockResponseData qiniuBlockResponseData2 = (QiniuBlockResponseData) parseQiniuResponse(this.client.newCall(builder.post(RequestBody.create(MediaType.parse("application/octet-stream"), bArr, 0, i2)).build()).execute(), QiniuBlockResponseData.class);
            validateCrc32Value(qiniuBlockResponseData2, bArr, 0, i2);
            return qiniuBlockResponseData2;
        } catch (Exception e) {
            int i4 = i3 - 1;
            if (i3 > 0) {
                return putFileBlocksToQiniu(qiniuBlockResponseData, i, bArr, i2, i4);
            }
            LOGGER.w(e);
            return null;
        }
    }

    private void validateCrc32Value(QiniuBlockResponseData qiniuBlockResponseData, byte[] bArr, int i, int i2) throws LCException {
        CRC32 crc32 = new CRC32();
        crc32.update(bArr, i, i2);
        long value = crc32.getValue();
        if (qiniuBlockResponseData != null && qiniuBlockResponseData.crc32 != value) {
            throw new LCException(-1, "CRC32 validation failure for chunk upload");
        }
    }

    public QiniuMKFileResponseData makeFile(int i, List<String> list, int i2) throws Exception {
        try {
            String str = String.format(QINIU_MKFILE_EP, this.uploadUrl, Integer.valueOf(i), Base64.encodeToString(this.fileKey.getBytes(), 10));
            String strJoin = StringUtil.join(",", list);
            Request.Builder builder = new Request.Builder();
            builder.url(str);
            builder.addHeader("Content-Type", "text/plain");
            builder.addHeader("Content-Length", String.valueOf(strJoin.length()));
            builder.addHeader("Authorization", "UpToken " + this.uploadToken);
            LOGGER.d("makeFile to qiniu with uploadUrl: " + str);
            return (QiniuMKFileResponseData) parseQiniuResponse(this.client.newCall(builder.post(RequestBody.create(MediaType.parse("text/plain"), strJoin)).build()).execute(), QiniuMKFileResponseData.class);
        } catch (Exception e) {
            int i3 = i2 - 1;
            if (i2 > 0) {
                return makeFile(i, list, i3);
            }
            LOGGER.w(e);
            return null;
        }
    }
}
