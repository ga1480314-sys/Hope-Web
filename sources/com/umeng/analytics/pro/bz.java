package com.umeng.analytics.pro;

import java.io.ByteArrayOutputStream;
import java.io.UnsupportedEncodingException;

/* JADX INFO: compiled from: TSerializer.java */
/* JADX INFO: loaded from: classes.dex */
public class bz {
    private final ByteArrayOutputStream a;
    private final db b;
    private cp c;

    public bz() {
        this(new cj.a());
    }

    public bz(cr crVar) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        this.a = byteArrayOutputStream;
        db dbVar = new db(byteArrayOutputStream);
        this.b = dbVar;
        this.c = crVar.a(dbVar);
    }

    public byte[] a(bq bqVar) throws bw {
        this.a.reset();
        bqVar.write(this.c);
        return this.a.toByteArray();
    }

    public String a(bq bqVar, String str) throws bw {
        try {
            return new String(a(bqVar), str);
        } catch (UnsupportedEncodingException unused) {
            throw new bw("JVM DOES NOT SUPPORT ENCODING: " + str);
        }
    }

    public String b(bq bqVar) throws bw {
        return new String(a(bqVar));
    }
}
