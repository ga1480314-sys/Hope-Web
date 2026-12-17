package com.googlecode.javaewah;

/* JADX INFO: loaded from: classes.dex */
public interface CloneableIterator<E> extends Cloneable {
    CloneableIterator<E> clone() throws CloneNotSupportedException;

    boolean hasNext();

    E next();
}
