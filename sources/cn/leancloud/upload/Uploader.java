package cn.leancloud.upload;

import cn.leancloud.LCException;

/* JADX INFO: loaded from: classes.dex */
public interface Uploader {
    boolean cancel(boolean z);

    LCException execute();

    boolean isCancelled();

    void publishProgress(int i);
}
