package com.umeng.analytics.pro;

/* JADX INFO: compiled from: TField.java */
/* JADX INFO: loaded from: classes.dex */
public class ck {
    public final String a;
    public final byte b;
    public final short c;

    public ck() {
        this("", (byte) 0, (short) 0);
    }

    public ck(String str, byte b, short s) {
        this.a = str;
        this.b = b;
        this.c = s;
    }

    public String toString() {
        return "<TField name:'" + this.a + "' type:" + ((int) this.b) + " field-id:" + ((int) this.c) + ">";
    }

    public boolean a(ck ckVar) {
        return this.b == ckVar.b && this.c == ckVar.c;
    }
}
