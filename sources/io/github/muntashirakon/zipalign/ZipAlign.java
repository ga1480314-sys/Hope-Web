package io.github.muntashirakon.zipalign;

/* JADX INFO: loaded from: classes2.dex */
public class ZipAlign {
    public static native boolean doZipAlign(String str, String str2, int i, boolean z);

    public static native boolean isZipAligned(String str, int i);

    static {
        System.loadLibrary("zipalign");
    }
}
