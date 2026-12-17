package org.apache.tools.ant.types.resources;

import java.util.ConcurrentModificationException;
import java.util.HashSet;
import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.Set;
import java.util.WeakHashMap;
import java.util.function.Function;
import org.apache.tools.ant.types.Resource;

/* JADX INFO: loaded from: classes2.dex */
class FailFast implements Iterator<Resource> {
    private static final WeakHashMap<Object, Set<FailFast>> MAP = new WeakHashMap<>();
    private final Object parent;
    private Iterator<Resource> wrapped;

    static synchronized void invalidate(Object obj) {
        Set<FailFast> set = MAP.get(obj);
        if (set != null) {
            set.clear();
        }
    }

    private static synchronized void add(FailFast failFast) {
        MAP.computeIfAbsent(failFast.parent, new Function() { // from class: org.apache.tools.ant.types.resources.FailFast$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return FailFast.lambda$add$0(obj);
            }
        }).add(failFast);
    }

    static /* synthetic */ Set lambda$add$0(Object obj) {
        return new HashSet();
    }

    private static synchronized void remove(FailFast failFast) {
        Set<FailFast> set = MAP.get(failFast.parent);
        if (set != null) {
            set.remove(failFast);
        }
    }

    private static synchronized void failFast(FailFast failFast) {
        if (!MAP.get(failFast.parent).contains(failFast)) {
            throw new ConcurrentModificationException();
        }
    }

    FailFast(Object obj, Iterator<Resource> it) {
        if (obj == null) {
            throw new IllegalArgumentException("parent object is null");
        }
        if (it == null) {
            throw new IllegalArgumentException("cannot wrap null iterator");
        }
        this.parent = obj;
        if (it.hasNext()) {
            this.wrapped = it;
            add(this);
        }
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        if (this.wrapped == null) {
            return false;
        }
        failFast(this);
        return this.wrapped.hasNext();
    }

    @Override // java.util.Iterator
    public Resource next() {
        Iterator<Resource> it = this.wrapped;
        if (it == null || !it.hasNext()) {
            throw new NoSuchElementException();
        }
        failFast(this);
        try {
            return this.wrapped.next();
        } finally {
            if (!this.wrapped.hasNext()) {
                this.wrapped = null;
                remove(this);
            }
        }
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException();
    }
}
