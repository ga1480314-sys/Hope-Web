package cn.leancloud.logging;

/* JADX INFO: loaded from: classes.dex */
public class DefaultLoggerAdapter extends InternalLoggerAdapter {
    @Override // cn.leancloud.logging.InternalLoggerAdapter
    public InternalLogger getLogger(String str) {
        return new DefaultLogger(str);
    }
}
