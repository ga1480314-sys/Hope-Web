package cn.leancloud.sign;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public class NativeSignHelper {
    public static native String generateRequestAuth();

    public static native void initialize(Context context);

    public static native String version();

    static {
        System.loadLibrary("leancloud-core");
    }
}
