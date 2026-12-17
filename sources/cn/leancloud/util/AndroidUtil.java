package cn.leancloud.util;

import android.content.Context;
import android.os.Looper;
import android.os.Process;

/* JADX INFO: loaded from: classes.dex */
public class AndroidUtil {
    public static boolean isMainThread() {
        return Looper.myLooper() == Looper.getMainLooper();
    }

    public static int checkPermission(Context context, String str) {
        if (context == null) {
            return -1;
        }
        return context.checkPermission(str, Process.myPid(), Process.myUid());
    }
}
