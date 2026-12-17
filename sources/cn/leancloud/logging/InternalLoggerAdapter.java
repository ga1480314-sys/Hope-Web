package cn.leancloud.logging;

/* JADX INFO: loaded from: classes.dex */
public abstract class InternalLoggerAdapter {
    public abstract InternalLogger getLogger(String str);

    public InternalLogger getLogger(Class cls) {
        if (cls == null) {
            return null;
        }
        return getLogger(cls.getCanonicalName());
    }
}
