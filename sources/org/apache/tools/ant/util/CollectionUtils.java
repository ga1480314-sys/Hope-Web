package org.apache.tools.ant.util;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Dictionary;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.Objects;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Collectors;

/* JADX INFO: loaded from: classes2.dex */
@Deprecated
public class CollectionUtils {

    @Deprecated
    public static final List EMPTY_LIST = Collections.EMPTY_LIST;

    @Deprecated
    public static boolean equals(Vector<?> vector, Vector<?> vector2) {
        return Objects.equals(vector, vector2);
    }

    @Deprecated
    public static boolean equals(final Dictionary<?, ?> dictionary, final Dictionary<?, ?> dictionary2) {
        if (dictionary == dictionary2) {
            return true;
        }
        if (dictionary == null || dictionary2 == null || dictionary.size() != dictionary2.size()) {
            return false;
        }
        return StreamUtils.enumerationAsStream(dictionary.keys()).allMatch(new Predicate() { // from class: org.apache.tools.ant.util.CollectionUtils$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return dictionary.get(obj).equals(dictionary2.get(obj));
            }
        });
    }

    @Deprecated
    public static String flattenToString(Collection<?> collection) {
        return (String) collection.stream().map(new Function() { // from class: org.apache.tools.ant.util.CollectionUtils$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return String.valueOf(obj);
            }
        }).collect(Collectors.joining(","));
    }

    @Deprecated
    public static <K, V> void putAll(final Dictionary<? super K, ? super V> dictionary, final Dictionary<? extends K, ? extends V> dictionary2) {
        StreamUtils.enumerationAsStream(dictionary2.keys()).forEach(new Consumer() { // from class: org.apache.tools.ant.util.CollectionUtils$$ExternalSyntheticLambda3
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                dictionary.put(obj, dictionary2.get(obj));
            }
        });
    }

    @Deprecated
    public static final class EmptyEnumeration<E> implements Enumeration<E> {
        @Override // java.util.Enumeration
        public boolean hasMoreElements() {
            return false;
        }

        @Override // java.util.Enumeration
        public E nextElement() throws NoSuchElementException {
            throw new NoSuchElementException();
        }
    }

    @Deprecated
    public static <E> Enumeration<E> append(Enumeration<E> enumeration, Enumeration<E> enumeration2) {
        return new CompoundEnumeration(enumeration, enumeration2);
    }

    @Deprecated
    public static <E> Enumeration<E> asEnumeration(final Iterator<E> it) {
        return new Enumeration<E>() { // from class: org.apache.tools.ant.util.CollectionUtils.1
            @Override // java.util.Enumeration
            public boolean hasMoreElements() {
                return it.hasNext();
            }

            @Override // java.util.Enumeration
            public E nextElement() {
                return (E) it.next();
            }
        };
    }

    @Deprecated
    public static <E> Iterator<E> asIterator(final Enumeration<E> enumeration) {
        return new Iterator<E>() { // from class: org.apache.tools.ant.util.CollectionUtils.2
            @Override // java.util.Iterator
            public boolean hasNext() {
                return enumeration.hasMoreElements();
            }

            @Override // java.util.Iterator
            public E next() {
                return (E) enumeration.nextElement();
            }

            @Override // java.util.Iterator
            public void remove() {
                throw new UnsupportedOperationException();
            }
        };
    }

    @Deprecated
    public static <T> Collection<T> asCollection(Iterator<? extends T> it) {
        final ArrayList arrayList = new ArrayList();
        Objects.requireNonNull(arrayList);
        it.forEachRemaining(new Consumer() { // from class: org.apache.tools.ant.util.CollectionUtils$$ExternalSyntheticLambda1
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                arrayList.add(obj);
            }
        });
        return arrayList;
    }

    private static final class CompoundEnumeration<E> implements Enumeration<E> {
        private final Enumeration<E> e1;
        private final Enumeration<E> e2;

        public CompoundEnumeration(Enumeration<E> enumeration, Enumeration<E> enumeration2) {
            this.e1 = enumeration;
            this.e2 = enumeration2;
        }

        @Override // java.util.Enumeration
        public boolean hasMoreElements() {
            return this.e1.hasMoreElements() || this.e2.hasMoreElements();
        }

        @Override // java.util.Enumeration
        public E nextElement() throws NoSuchElementException {
            if (this.e1.hasMoreElements()) {
                return this.e1.nextElement();
            }
            return this.e2.nextElement();
        }
    }

    @Deprecated
    public static int frequency(Collection<?> collection, Object obj) {
        if (collection == null) {
            return 0;
        }
        return Collections.frequency(collection, obj);
    }

    private CollectionUtils() {
    }
}
