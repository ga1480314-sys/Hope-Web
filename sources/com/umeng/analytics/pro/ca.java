package com.umeng.analytics.pro;

import com.umeng.analytics.pro.bx;
import com.umeng.analytics.pro.ca;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.apache.commons.lang3.StringUtils;

/* JADX INFO: compiled from: TUnion.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class ca<T extends ca<?, ?>, F extends bx> implements bq<T, F> {
    private static final Map<Class<? extends cx>, cy> c;
    protected Object a;
    protected F b;

    protected abstract F a(short s);

    protected abstract Object a(cp cpVar, ck ckVar) throws bw;

    protected abstract Object a(cp cpVar, short s) throws bw;

    protected abstract void a(cp cpVar) throws bw;

    protected abstract void b(F f, Object obj) throws ClassCastException;

    protected abstract void b(cp cpVar) throws bw;

    protected abstract ck c(F f);

    protected abstract cu d();

    protected ca() {
        this.b = null;
        this.a = null;
    }

    static {
        HashMap map = new HashMap();
        c = map;
        map.put(cz.class, new b());
        map.put(da.class, new d());
    }

    protected ca(F f, Object obj) {
        a(f, obj);
    }

    protected ca(ca<T, F> caVar) {
        if (!caVar.getClass().equals(getClass())) {
            throw new ClassCastException();
        }
        this.b = caVar.b;
        this.a = a(caVar.a);
    }

    private static Object a(Object obj) {
        if (obj instanceof bq) {
            return ((bq) obj).deepCopy();
        }
        if (obj instanceof ByteBuffer) {
            return br.d((ByteBuffer) obj);
        }
        if (obj instanceof List) {
            return a((List) obj);
        }
        if (obj instanceof Set) {
            return a((Set) obj);
        }
        return obj instanceof Map ? a((Map<Object, Object>) obj) : obj;
    }

    private static Map a(Map<Object, Object> map) {
        HashMap map2 = new HashMap();
        for (Map.Entry<Object, Object> entry : map.entrySet()) {
            map2.put(a(entry.getKey()), a(entry.getValue()));
        }
        return map2;
    }

    private static Set a(Set set) {
        HashSet hashSet = new HashSet();
        Iterator it = set.iterator();
        while (it.hasNext()) {
            hashSet.add(a(it.next()));
        }
        return hashSet;
    }

    private static List a(List list) {
        ArrayList arrayList = new ArrayList(list.size());
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(a(it.next()));
        }
        return arrayList;
    }

    public F a() {
        return this.b;
    }

    public Object b() {
        return this.a;
    }

    public Object a(F f) {
        if (f != this.b) {
            throw new IllegalArgumentException("Cannot get the value of field " + f + " because union's set field is " + this.b);
        }
        return b();
    }

    public Object a(int i) {
        return a(a((short) i));
    }

    public boolean c() {
        return this.b != null;
    }

    public boolean b(F f) {
        return this.b == f;
    }

    public boolean b(int i) {
        return b(a((short) i));
    }

    @Override // com.umeng.analytics.pro.bq
    public void read(cp cpVar) throws bw {
        c.get(cpVar.D()).b().b(cpVar, this);
    }

    public void a(F f, Object obj) {
        b(f, obj);
        this.b = f;
        this.a = obj;
    }

    public void a(int i, Object obj) {
        a(a((short) i), obj);
    }

    @Override // com.umeng.analytics.pro.bq
    public void write(cp cpVar) throws bw {
        c.get(cpVar.D()).b().a(cpVar, this);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("<");
        sb.append(getClass().getSimpleName());
        sb.append(StringUtils.SPACE);
        if (a() != null) {
            Object objB = b();
            sb.append(c(a()).a);
            sb.append(":");
            if (objB instanceof ByteBuffer) {
                br.a((ByteBuffer) objB, sb);
            } else {
                sb.append(objB.toString());
            }
        }
        sb.append(">");
        return sb.toString();
    }

    @Override // com.umeng.analytics.pro.bq
    public final void clear() {
        this.b = null;
        this.a = null;
    }

    /* JADX INFO: compiled from: TUnion.java */
    private static class b implements cy {
        private b() {
        }

        @Override // com.umeng.analytics.pro.cy
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public a b() {
            return new a();
        }
    }

    /* JADX INFO: compiled from: TUnion.java */
    private static class a extends cz<ca> {
        private a() {
        }

        @Override // com.umeng.analytics.pro.cx
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public void b(cp cpVar, ca caVar) throws bw {
            caVar.b = null;
            caVar.a = null;
            cpVar.j();
            ck ckVarL = cpVar.l();
            caVar.a = caVar.a(cpVar, ckVarL);
            if (caVar.a != null) {
                caVar.b = (F) caVar.a(ckVarL.c);
            }
            cpVar.m();
            cpVar.l();
            cpVar.k();
        }

        @Override // com.umeng.analytics.pro.cx
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(cp cpVar, ca caVar) throws bw {
            if (caVar.a() == null || caVar.b() == null) {
                throw new cq("Cannot write a TUnion with no set value!");
            }
            cpVar.a(caVar.d());
            cpVar.a(caVar.c(caVar.b));
            caVar.a(cpVar);
            cpVar.c();
            cpVar.d();
            cpVar.b();
        }
    }

    /* JADX INFO: compiled from: TUnion.java */
    private static class d implements cy {
        private d() {
        }

        @Override // com.umeng.analytics.pro.cy
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public c b() {
            return new c();
        }
    }

    /* JADX INFO: compiled from: TUnion.java */
    private static class c extends da<ca> {
        private c() {
        }

        @Override // com.umeng.analytics.pro.cx
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public void b(cp cpVar, ca caVar) throws bw {
            caVar.b = null;
            caVar.a = null;
            short sV = cpVar.v();
            caVar.a = caVar.a(cpVar, sV);
            if (caVar.a != null) {
                caVar.b = (F) caVar.a(sV);
            }
        }

        @Override // com.umeng.analytics.pro.cx
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(cp cpVar, ca caVar) throws bw {
            if (caVar.a() == null || caVar.b() == null) {
                throw new cq("Cannot write a TUnion with no set value!");
            }
            cpVar.a(caVar.b.a());
            caVar.b(cpVar);
        }
    }
}
