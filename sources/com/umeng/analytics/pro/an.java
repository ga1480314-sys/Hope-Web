package com.umeng.analytics.pro;

import android.text.TextUtils;
import org.json.JSONObject;

/* JADX INFO: compiled from: HttpPostDataThread.java */
/* JADX INFO: loaded from: classes.dex */
public class an implements Runnable {
    public static final String a = "https://aspect-upush.umeng.com/occa/v1/event/report";
    private String b;
    private String c;

    public an(String str, JSONObject jSONObject) {
        this.b = str;
        this.c = jSONObject.toString();
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            if (TextUtils.isEmpty(this.c)) {
                return;
            }
            am.b(this.b, this.c.getBytes());
        } catch (Throwable unused) {
        }
    }
}
