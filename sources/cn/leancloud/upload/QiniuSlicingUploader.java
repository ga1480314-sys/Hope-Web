package cn.leancloud.upload;

import cn.leancloud.LCException;
import cn.leancloud.LCFile;
import cn.leancloud.LCLogger;
import cn.leancloud.callback.ProgressCallback;
import cn.leancloud.utils.LogUtil;
import java.io.InputStream;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
class QiniuSlicingUploader extends HttpClientUploader {
    private static LCLogger LOGGER = LogUtil.getLogger(QiniuSlicingUploader.class);
    private String fileKey;
    private FileUploader.ProgressCalculator progressCalculator;
    private QiniuAccessor qiniuAccessor;
    private final String token;
    private int uploadChunkSize;

    QiniuSlicingUploader(LCFile lCFile, String str, String str2, ProgressCallback progressCallback) {
        super(lCFile, progressCallback);
        this.uploadChunkSize = 262144;
        this.fileKey = null;
        this.token = str;
        this.fileKey = lCFile.getKey();
        this.qiniuAccessor = new QiniuAccessor(getOKHttpClient(), str, this.fileKey, str2);
        LOGGER.d("Constructor with token=" + str + ", key=" + this.fileKey + ", accessor=" + this.qiniuAccessor);
    }

    /* JADX WARN: Code duplicated, block: B:104:0x0239 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // cn.leancloud.upload.Uploader
    public LCException execute() throws Throwable {
        InputStream inputStream;
        int i;
        int i2;
        String str;
        byte[] bArr = new byte[this.uploadChunkSize];
        int size = this.avFile.getSize();
        int i3 = 4194304;
        int i4 = 0;
        int i5 = (size / 4194304) + (size % 4194304 > 0 ? 1 : 0);
        ArrayList arrayList = new ArrayList(i5);
        this.progressCalculator = new FileUploader.ProgressCalculator(i5, new FileUploader.FileUploadProgressCallback() { // from class: cn.leancloud.upload.QiniuSlicingUploader.1
            @Override // cn.leancloud.upload.FileUploader.FileUploadProgressCallback
            public void onProgress(int i6) {
                QiniuSlicingUploader.this.publishProgress(i6);
            }
        });
        try {
            InputStream dataStream = this.avFile.getDataStream();
            try {
                if (dataStream == null) {
                    LCException lCException = new LCException(LCException.FILE_UPLOAD_FAILURE, "failed to upload file to qiniu bcz current file has not data stream.");
                    if (dataStream != null) {
                        try {
                            dataStream.close();
                        } catch (Exception unused) {
                        }
                    }
                    return lCException;
                }
                try {
                    LOGGER.d("begin to upload qiniu. chunkSize=" + this.uploadChunkSize + ", blockCount=" + i5 + ", is=" + dataStream);
                    int i6 = 0;
                    while (true) {
                        int i7 = 6;
                        String str2 = ") result=";
                        if (i6 >= i5) {
                            InputStream inputStream2 = dataStream;
                            QiniuAccessor.QiniuMKFileResponseData qiniuMKFileResponseDataMakeFile = this.qiniuAccessor.makeFile(size, arrayList, 6);
                            LOGGER.d("makeFile(fileSize=" + size + ") result=" + qiniuMKFileResponseDataMakeFile);
                            if (qiniuMKFileResponseDataMakeFile == null || !qiniuMKFileResponseDataMakeFile.key.equals(this.fileKey)) {
                                LCException lCException2 = new LCException(-1, "upload file failure");
                                if (inputStream2 != null) {
                                    try {
                                        inputStream2.close();
                                    } catch (Exception unused2) {
                                    }
                                }
                                return lCException2;
                            }
                            if (inputStream2 == null) {
                                return null;
                            }
                            try {
                                inputStream2.close();
                                return null;
                            } catch (Exception unused3) {
                                return null;
                            }
                        }
                        int i8 = i6 * i3;
                        int i9 = i6 == i5 + (-1) ? size - i8 : i3;
                        int i10 = this.uploadChunkSize;
                        int i11 = (i9 / i10) + (i9 % i10 > 0 ? 1 : i4);
                        int i12 = i4;
                        QiniuAccessor.QiniuBlockResponseData qiniuBlockResponseData = null;
                        while (i12 < i11) {
                            int i13 = this.uploadChunkSize;
                            int i14 = i12 * i13;
                            if (i12 == i11 - 1) {
                                i13 = i9 - i14;
                            }
                            int i15 = dataStream.read(bArr, i4, i13 + 0);
                            int i16 = i15 + 0;
                            while (i15 > 0 && i16 < i13) {
                                i15 = dataStream.read(bArr, i16, i13 - i16);
                                i16 += i15;
                            }
                            if (i12 == 0) {
                                QiniuAccessor.QiniuBlockResponseData qiniuBlockResponseDataCreateBlockInQiniu = this.qiniuAccessor.createBlockInQiniu(i9, i13, bArr, i7);
                                int i17 = i8;
                                int i18 = i11;
                                LOGGER.d("createBlockInQiniu(curBlockSize=" + i9 + ", curChunkSize=" + i13 + str2 + qiniuBlockResponseDataCreateBlockInQiniu);
                                str = str2;
                                qiniuBlockResponseData = qiniuBlockResponseDataCreateBlockInQiniu;
                                i = i17;
                                i2 = i18;
                            } else {
                                int i19 = i8;
                                String str3 = str2;
                                byte[] bArr2 = bArr;
                                i = i19;
                                i2 = i11;
                                QiniuAccessor.QiniuBlockResponseData qiniuBlockResponseDataPutFileBlocksToQiniu = this.qiniuAccessor.putFileBlocksToQiniu(qiniuBlockResponseData, i19, bArr2, i13, 6);
                                str = str3;
                                LOGGER.d("putFileBlocksToQiniu(lastRes=" + qiniuBlockResponseData + ", curBlockOffset=" + i + ", curChunkSize=" + i13 + str + qiniuBlockResponseDataPutFileBlocksToQiniu);
                                qiniuBlockResponseData = qiniuBlockResponseDataPutFileBlocksToQiniu;
                            }
                            try {
                                i12++;
                                i8 = i;
                                str2 = str;
                                i11 = i2;
                                bArr = bArr;
                                i5 = i5;
                                dataStream = dataStream;
                                i9 = i9;
                                i7 = 6;
                                i4 = 0;
                            } catch (Exception e) {
                                e = e;
                            } catch (Throwable th) {
                                th = th;
                                inputStream = dataStream;
                                if (inputStream != null) {
                                    try {
                                        inputStream.close();
                                    } catch (Exception unused4) {
                                    }
                                }
                                throw th;
                            }
                        }
                        byte[] bArr3 = bArr;
                        InputStream inputStream3 = dataStream;
                        int i20 = i5;
                        QiniuAccessor.QiniuBlockResponseData qiniuBlockResponseData2 = qiniuBlockResponseData;
                        if (qiniuBlockResponseData2 == null) {
                            LCException lCException3 = new LCException(LCException.FILE_UPLOAD_FAILURE, "failed to upload file to qiniu.");
                            if (inputStream3 != null) {
                                try {
                                    inputStream3.close();
                                } catch (Exception unused5) {
                                }
                            }
                            return lCException3;
                        }
                        arrayList.add(qiniuBlockResponseData2.getCtx());
                        this.progressCalculator.publishProgress(i6, 100);
                        LOGGER.d("finished to upload block(" + i6 + "), ctx=" + qiniuBlockResponseData2.getCtx());
                        i6++;
                        bArr = bArr3;
                        i5 = i20;
                        dataStream = inputStream3;
                        i3 = 4194304;
                        i4 = 0;
                        inputStream = dataStream;
                        try {
                            LCException lCException4 = new LCException(e);
                            if (inputStream != null) {
                                try {
                                    inputStream.close();
                                } catch (Exception unused6) {
                                }
                            }
                            return lCException4;
                        } catch (Throwable th2) {
                            th = th2;
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            throw th;
                        }
                    }
                } catch (Exception e2) {
                    e = e2;
                    dataStream = dataStream;
                } catch (Throwable th3) {
                    th = th3;
                    dataStream = dataStream;
                }
            } catch (Exception e3) {
                e = e3;
                inputStream = dataStream;
            } catch (Throwable th4) {
                th = th4;
                inputStream = dataStream;
            }
        } catch (Exception e4) {
            e = e4;
            inputStream = null;
        } catch (Throwable th5) {
            th = th5;
            inputStream = null;
        }
    }
}
