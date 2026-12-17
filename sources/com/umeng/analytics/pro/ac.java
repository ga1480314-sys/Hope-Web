package com.umeng.analytics.pro;

/* JADX INFO: compiled from: DelayedStartCondition.java */
/* JADX INFO: loaded from: classes.dex */
public class ac implements aa {
    private long a;

    @Override // com.umeng.analytics.pro.aa
    public boolean a() {
        return true;
    }

    public ac(long j) {
        this.a = j;
    }

    @Override // com.umeng.analytics.pro.aa
    public boolean b() {
        return !a();
    }

    @Override // com.umeng.analytics.pro.aa
    public long c() {
        return this.a;
    }
}
