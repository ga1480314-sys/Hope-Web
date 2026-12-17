package org.apache.tools.ant;

import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public interface Evaluable<T> extends Supplier<T> {
    T eval();

    @Override // java.util.function.Supplier
    default T get() {
        return eval();
    }
}
