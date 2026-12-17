package com.umeng.analytics.pro;

import com.sun.mail.imap.IMAPStore;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import java.nio.ByteBuffer;
import java.util.BitSet;
import java.util.Collections;
import java.util.EnumMap;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: UMEnvelope.java */
/* JADX INFO: loaded from: classes.dex */
public class bi implements bq<bi, e>, Serializable, Cloneable {
    private static final int A = 2;
    private static final int B = 3;
    public static final Map<e, cc> k;
    private static final long l = 420342210744516016L;
    private static final cu m = new cu("UMEnvelope");
    private static final ck n = new ck("version", (byte) 11, 1);
    private static final ck o = new ck(IMAPStore.ID_ADDRESS, (byte) 11, 2);
    private static final ck p = new ck("signature", (byte) 11, 3);
    private static final ck q = new ck("serial_num", (byte) 8, 4);
    private static final ck r = new ck("ts_secs", (byte) 8, 5);
    private static final ck s = new ck("length", (byte) 8, 6);
    private static final ck t = new ck("entity", (byte) 11, 7);
    private static final ck u = new ck("guid", (byte) 11, 8);
    private static final ck v = new ck("checksum", (byte) 11, 9);
    private static final ck w = new ck("codex", (byte) 8, 10);
    private static final Map<Class<? extends cx>, cy> x;
    private static final int y = 0;
    private static final int z = 1;
    private byte C;
    private e[] D;
    public String a;
    public String b;
    public String c;
    public int d;
    public int e;
    public int f;
    public ByteBuffer g;
    public String h;
    public String i;
    public int j;

    static {
        HashMap map = new HashMap();
        x = map;
        map.put(cz.class, new b());
        map.put(da.class, new d());
        EnumMap enumMap = new EnumMap(e.class);
        enumMap.put(e.VERSION, new cc("version", (byte) 1, new cd((byte) 11)));
        enumMap.put(e.ADDRESS, new cc(IMAPStore.ID_ADDRESS, (byte) 1, new cd((byte) 11)));
        enumMap.put(e.SIGNATURE, new cc("signature", (byte) 1, new cd((byte) 11)));
        enumMap.put(e.SERIAL_NUM, new cc("serial_num", (byte) 1, new cd((byte) 8)));
        enumMap.put(e.TS_SECS, new cc("ts_secs", (byte) 1, new cd((byte) 8)));
        enumMap.put(e.LENGTH, new cc("length", (byte) 1, new cd((byte) 8)));
        enumMap.put(e.ENTITY, new cc("entity", (byte) 1, new cd((byte) 11, true)));
        enumMap.put(e.GUID, new cc("guid", (byte) 1, new cd((byte) 11)));
        enumMap.put(e.CHECKSUM, new cc("checksum", (byte) 1, new cd((byte) 11)));
        enumMap.put(e.CODEX, new cc("codex", (byte) 2, new cd((byte) 8)));
        Map<e, cc> mapUnmodifiableMap = Collections.unmodifiableMap(enumMap);
        k = mapUnmodifiableMap;
        cc.a(bi.class, mapUnmodifiableMap);
    }

    /* JADX INFO: compiled from: UMEnvelope.java */
    public enum e implements bx {
        VERSION(1, "version"),
        ADDRESS(2, IMAPStore.ID_ADDRESS),
        SIGNATURE(3, "signature"),
        SERIAL_NUM(4, "serial_num"),
        TS_SECS(5, "ts_secs"),
        LENGTH(6, "length"),
        ENTITY(7, "entity"),
        GUID(8, "guid"),
        CHECKSUM(9, "checksum"),
        CODEX(10, "codex");

        private static final Map<String, e> k = new HashMap();
        private final short l;
        private final String m;

        static {
            for (e eVar : EnumSet.allOf(e.class)) {
                k.put(eVar.b(), eVar);
            }
        }

        public static e a(int i) {
            switch (i) {
                case 1:
                    return VERSION;
                case 2:
                    return ADDRESS;
                case 3:
                    return SIGNATURE;
                case 4:
                    return SERIAL_NUM;
                case 5:
                    return TS_SECS;
                case 6:
                    return LENGTH;
                case 7:
                    return ENTITY;
                case 8:
                    return GUID;
                case 9:
                    return CHECKSUM;
                case 10:
                    return CODEX;
                default:
                    return null;
            }
        }

        public static e b(int i) {
            e eVarA = a(i);
            if (eVarA != null) {
                return eVarA;
            }
            throw new IllegalArgumentException("Field " + i + " doesn't exist!");
        }

        public static e a(String str) {
            return k.get(str);
        }

        e(short s, String str) {
            this.l = s;
            this.m = str;
        }

        @Override // com.umeng.analytics.pro.bx
        public short a() {
            return this.l;
        }

        @Override // com.umeng.analytics.pro.bx
        public String b() {
            return this.m;
        }
    }

    public bi() {
        this.C = (byte) 0;
        this.D = new e[]{e.CODEX};
    }

    public bi(String str, String str2, String str3, int i, int i2, int i3, ByteBuffer byteBuffer, String str4, String str5) {
        this();
        this.a = str;
        this.b = str2;
        this.c = str3;
        this.d = i;
        d(true);
        this.e = i2;
        e(true);
        this.f = i3;
        f(true);
        this.g = byteBuffer;
        this.h = str4;
        this.i = str5;
    }

    public bi(bi biVar) {
        this.C = (byte) 0;
        this.D = new e[]{e.CODEX};
        this.C = biVar.C;
        if (biVar.d()) {
            this.a = biVar.a;
        }
        if (biVar.g()) {
            this.b = biVar.b;
        }
        if (biVar.j()) {
            this.c = biVar.c;
        }
        this.d = biVar.d;
        this.e = biVar.e;
        this.f = biVar.f;
        if (biVar.w()) {
            this.g = br.d(biVar.g);
        }
        if (biVar.z()) {
            this.h = biVar.h;
        }
        if (biVar.C()) {
            this.i = biVar.i;
        }
        this.j = biVar.j;
    }

    @Override // com.umeng.analytics.pro.bq
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public bi deepCopy() {
        return new bi(this);
    }

    @Override // com.umeng.analytics.pro.bq
    public void clear() {
        this.a = null;
        this.b = null;
        this.c = null;
        d(false);
        this.d = 0;
        e(false);
        this.e = 0;
        f(false);
        this.f = 0;
        this.g = null;
        this.h = null;
        this.i = null;
        j(false);
        this.j = 0;
    }

    public String b() {
        return this.a;
    }

    public bi a(String str) {
        this.a = str;
        return this;
    }

    public void c() {
        this.a = null;
    }

    public boolean d() {
        return this.a != null;
    }

    public void a(boolean z2) {
        if (z2) {
            return;
        }
        this.a = null;
    }

    public String e() {
        return this.b;
    }

    public bi b(String str) {
        this.b = str;
        return this;
    }

    public void f() {
        this.b = null;
    }

    public boolean g() {
        return this.b != null;
    }

    public void b(boolean z2) {
        if (z2) {
            return;
        }
        this.b = null;
    }

    public String h() {
        return this.c;
    }

    public bi c(String str) {
        this.c = str;
        return this;
    }

    public void i() {
        this.c = null;
    }

    public boolean j() {
        return this.c != null;
    }

    public void c(boolean z2) {
        if (z2) {
            return;
        }
        this.c = null;
    }

    public int k() {
        return this.d;
    }

    public bi a(int i) {
        this.d = i;
        d(true);
        return this;
    }

    public void l() {
        this.C = bn.b(this.C, 0);
    }

    public boolean m() {
        return bn.a(this.C, 0);
    }

    public void d(boolean z2) {
        this.C = bn.a(this.C, 0, z2);
    }

    public int n() {
        return this.e;
    }

    public bi b(int i) {
        this.e = i;
        e(true);
        return this;
    }

    public void o() {
        this.C = bn.b(this.C, 1);
    }

    public boolean p() {
        return bn.a(this.C, 1);
    }

    public void e(boolean z2) {
        this.C = bn.a(this.C, 1, z2);
    }

    public int q() {
        return this.f;
    }

    public bi c(int i) {
        this.f = i;
        f(true);
        return this;
    }

    public void r() {
        this.C = bn.b(this.C, 2);
    }

    public boolean s() {
        return bn.a(this.C, 2);
    }

    public void f(boolean z2) {
        this.C = bn.a(this.C, 2, z2);
    }

    public byte[] t() {
        a(br.c(this.g));
        ByteBuffer byteBuffer = this.g;
        if (byteBuffer == null) {
            return null;
        }
        return byteBuffer.array();
    }

    public ByteBuffer u() {
        return this.g;
    }

    public bi a(byte[] bArr) {
        ByteBuffer byteBufferWrap;
        if (bArr == null) {
            byteBufferWrap = null;
        } else {
            byteBufferWrap = ByteBuffer.wrap(bArr);
        }
        a(byteBufferWrap);
        return this;
    }

    public bi a(ByteBuffer byteBuffer) {
        this.g = byteBuffer;
        return this;
    }

    public void v() {
        this.g = null;
    }

    public boolean w() {
        return this.g != null;
    }

    public void g(boolean z2) {
        if (z2) {
            return;
        }
        this.g = null;
    }

    public String x() {
        return this.h;
    }

    public bi d(String str) {
        this.h = str;
        return this;
    }

    public void y() {
        this.h = null;
    }

    public boolean z() {
        return this.h != null;
    }

    public void h(boolean z2) {
        if (z2) {
            return;
        }
        this.h = null;
    }

    public String A() {
        return this.i;
    }

    public bi e(String str) {
        this.i = str;
        return this;
    }

    public void B() {
        this.i = null;
    }

    public boolean C() {
        return this.i != null;
    }

    public void i(boolean z2) {
        if (z2) {
            return;
        }
        this.i = null;
    }

    public int D() {
        return this.j;
    }

    public bi d(int i) {
        this.j = i;
        j(true);
        return this;
    }

    public void E() {
        this.C = bn.b(this.C, 3);
    }

    public boolean F() {
        return bn.a(this.C, 3);
    }

    public void j(boolean z2) {
        this.C = bn.a(this.C, 3, z2);
    }

    @Override // com.umeng.analytics.pro.bq
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public e fieldForId(int i) {
        return e.a(i);
    }

    @Override // com.umeng.analytics.pro.bq
    public void read(cp cpVar) throws bw {
        x.get(cpVar.D()).b().b(cpVar, this);
    }

    @Override // com.umeng.analytics.pro.bq
    public void write(cp cpVar) throws bw {
        x.get(cpVar.D()).b().a(cpVar, this);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("UMEnvelope(");
        sb.append("version:");
        String str = this.a;
        if (str == null) {
            sb.append("null");
        } else {
            sb.append(str);
        }
        sb.append(", ");
        sb.append("address:");
        String str2 = this.b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("signature:");
        String str3 = this.c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        sb.append(", ");
        sb.append("serial_num:");
        sb.append(this.d);
        sb.append(", ");
        sb.append("ts_secs:");
        sb.append(this.e);
        sb.append(", ");
        sb.append("length:");
        sb.append(this.f);
        sb.append(", ");
        sb.append("entity:");
        ByteBuffer byteBuffer = this.g;
        if (byteBuffer == null) {
            sb.append("null");
        } else {
            br.a(byteBuffer, sb);
        }
        sb.append(", ");
        sb.append("guid:");
        String str4 = this.h;
        if (str4 == null) {
            sb.append("null");
        } else {
            sb.append(str4);
        }
        sb.append(", ");
        sb.append("checksum:");
        String str5 = this.i;
        if (str5 == null) {
            sb.append("null");
        } else {
            sb.append(str5);
        }
        if (F()) {
            sb.append(", ");
            sb.append("codex:");
            sb.append(this.j);
        }
        sb.append(")");
        return sb.toString();
    }

    public void G() throws bw {
        if (this.a == null) {
            throw new cq("Required field 'version' was not present! Struct: " + toString());
        }
        if (this.b == null) {
            throw new cq("Required field 'address' was not present! Struct: " + toString());
        }
        if (this.c == null) {
            throw new cq("Required field 'signature' was not present! Struct: " + toString());
        }
        if (this.g == null) {
            throw new cq("Required field 'entity' was not present! Struct: " + toString());
        }
        if (this.h == null) {
            throw new cq("Required field 'guid' was not present! Struct: " + toString());
        }
        if (this.i == null) {
            throw new cq("Required field 'checksum' was not present! Struct: " + toString());
        }
    }

    private void a(ObjectOutputStream objectOutputStream) throws IOException {
        try {
            write(new cj(new db(objectOutputStream)));
        } catch (bw e2) {
            throw new IOException(e2.getMessage());
        }
    }

    private void a(ObjectInputStream objectInputStream) throws IOException, ClassNotFoundException {
        try {
            this.C = (byte) 0;
            read(new cj(new db(objectInputStream)));
        } catch (bw e2) {
            throw new IOException(e2.getMessage());
        }
    }

    /* JADX INFO: compiled from: UMEnvelope.java */
    private static class b implements cy {
        private b() {
        }

        @Override // com.umeng.analytics.pro.cy
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public a b() {
            return new a();
        }
    }

    /* JADX INFO: compiled from: UMEnvelope.java */
    private static class a extends cz<bi> {
        private a() {
        }

        @Override // com.umeng.analytics.pro.cx
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public void b(cp cpVar, bi biVar) throws bw {
            cpVar.j();
            while (true) {
                ck ckVarL = cpVar.l();
                if (ckVarL.b == 0) {
                    break;
                }
                switch (ckVarL.c) {
                    case 1:
                        if (ckVarL.b == 11) {
                            biVar.a = cpVar.z();
                            biVar.a(true);
                        } else {
                            cs.a(cpVar, ckVarL.b);
                        }
                        break;
                    case 2:
                        if (ckVarL.b == 11) {
                            biVar.b = cpVar.z();
                            biVar.b(true);
                        } else {
                            cs.a(cpVar, ckVarL.b);
                        }
                        break;
                    case 3:
                        if (ckVarL.b == 11) {
                            biVar.c = cpVar.z();
                            biVar.c(true);
                        } else {
                            cs.a(cpVar, ckVarL.b);
                        }
                        break;
                    case 4:
                        if (ckVarL.b == 8) {
                            biVar.d = cpVar.w();
                            biVar.d(true);
                        } else {
                            cs.a(cpVar, ckVarL.b);
                        }
                        break;
                    case 5:
                        if (ckVarL.b == 8) {
                            biVar.e = cpVar.w();
                            biVar.e(true);
                        } else {
                            cs.a(cpVar, ckVarL.b);
                        }
                        break;
                    case 6:
                        if (ckVarL.b == 8) {
                            biVar.f = cpVar.w();
                            biVar.f(true);
                        } else {
                            cs.a(cpVar, ckVarL.b);
                        }
                        break;
                    case 7:
                        if (ckVarL.b == 11) {
                            biVar.g = cpVar.A();
                            biVar.g(true);
                        } else {
                            cs.a(cpVar, ckVarL.b);
                        }
                        break;
                    case 8:
                        if (ckVarL.b == 11) {
                            biVar.h = cpVar.z();
                            biVar.h(true);
                        } else {
                            cs.a(cpVar, ckVarL.b);
                        }
                        break;
                    case 9:
                        if (ckVarL.b == 11) {
                            biVar.i = cpVar.z();
                            biVar.i(true);
                        } else {
                            cs.a(cpVar, ckVarL.b);
                        }
                        break;
                    case 10:
                        if (ckVarL.b == 8) {
                            biVar.j = cpVar.w();
                            biVar.j(true);
                        } else {
                            cs.a(cpVar, ckVarL.b);
                        }
                        break;
                    default:
                        cs.a(cpVar, ckVarL.b);
                        break;
                }
                cpVar.m();
            }
            cpVar.k();
            if (!biVar.m()) {
                throw new cq("Required field 'serial_num' was not found in serialized data! Struct: " + toString());
            }
            if (!biVar.p()) {
                throw new cq("Required field 'ts_secs' was not found in serialized data! Struct: " + toString());
            }
            if (!biVar.s()) {
                throw new cq("Required field 'length' was not found in serialized data! Struct: " + toString());
            }
            biVar.G();
        }

        @Override // com.umeng.analytics.pro.cx
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(cp cpVar, bi biVar) throws bw {
            biVar.G();
            cpVar.a(bi.m);
            if (biVar.a != null) {
                cpVar.a(bi.n);
                cpVar.a(biVar.a);
                cpVar.c();
            }
            if (biVar.b != null) {
                cpVar.a(bi.o);
                cpVar.a(biVar.b);
                cpVar.c();
            }
            if (biVar.c != null) {
                cpVar.a(bi.p);
                cpVar.a(biVar.c);
                cpVar.c();
            }
            cpVar.a(bi.q);
            cpVar.a(biVar.d);
            cpVar.c();
            cpVar.a(bi.r);
            cpVar.a(biVar.e);
            cpVar.c();
            cpVar.a(bi.s);
            cpVar.a(biVar.f);
            cpVar.c();
            if (biVar.g != null) {
                cpVar.a(bi.t);
                cpVar.a(biVar.g);
                cpVar.c();
            }
            if (biVar.h != null) {
                cpVar.a(bi.u);
                cpVar.a(biVar.h);
                cpVar.c();
            }
            if (biVar.i != null) {
                cpVar.a(bi.v);
                cpVar.a(biVar.i);
                cpVar.c();
            }
            if (biVar.F()) {
                cpVar.a(bi.w);
                cpVar.a(biVar.j);
                cpVar.c();
            }
            cpVar.d();
            cpVar.b();
        }
    }

    /* JADX INFO: compiled from: UMEnvelope.java */
    private static class d implements cy {
        private d() {
        }

        @Override // com.umeng.analytics.pro.cy
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public c b() {
            return new c();
        }
    }

    /* JADX INFO: compiled from: UMEnvelope.java */
    private static class c extends da<bi> {
        private c() {
        }

        @Override // com.umeng.analytics.pro.cx
        public void a(cp cpVar, bi biVar) throws bw {
            cv cvVar = (cv) cpVar;
            cvVar.a(biVar.a);
            cvVar.a(biVar.b);
            cvVar.a(biVar.c);
            cvVar.a(biVar.d);
            cvVar.a(biVar.e);
            cvVar.a(biVar.f);
            cvVar.a(biVar.g);
            cvVar.a(biVar.h);
            cvVar.a(biVar.i);
            BitSet bitSet = new BitSet();
            if (biVar.F()) {
                bitSet.set(0);
            }
            cvVar.a(bitSet, 1);
            if (biVar.F()) {
                cvVar.a(biVar.j);
            }
        }

        @Override // com.umeng.analytics.pro.cx
        public void b(cp cpVar, bi biVar) throws bw {
            cv cvVar = (cv) cpVar;
            biVar.a = cvVar.z();
            biVar.a(true);
            biVar.b = cvVar.z();
            biVar.b(true);
            biVar.c = cvVar.z();
            biVar.c(true);
            biVar.d = cvVar.w();
            biVar.d(true);
            biVar.e = cvVar.w();
            biVar.e(true);
            biVar.f = cvVar.w();
            biVar.f(true);
            biVar.g = cvVar.A();
            biVar.g(true);
            biVar.h = cvVar.z();
            biVar.h(true);
            biVar.i = cvVar.z();
            biVar.i(true);
            if (cvVar.b(1).get(0)) {
                biVar.j = cvVar.w();
                biVar.j(true);
            }
        }
    }
}
