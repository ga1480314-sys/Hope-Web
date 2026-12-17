package com.efs.sdk.base.core.b;

import com.efs.sdk.base.core.util.Log;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class b {
    private ConcurrentHashMap<Byte, e> a = new ConcurrentHashMap<>();

    public final e a(byte b) {
        if (!this.a.containsKey(Byte.valueOf(b))) {
            if (b == 1) {
                this.a.putIfAbsent(Byte.valueOf(b), new g());
            } else if (b == 2) {
                this.a.putIfAbsent(Byte.valueOf(b), new d());
            } else {
                Log.w("efs.cache", "Cache module not support protocol ".concat(String.valueOf((int) b)));
            }
        }
        return this.a.get(Byte.valueOf(b));
    }
}
