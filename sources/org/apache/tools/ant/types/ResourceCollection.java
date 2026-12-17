package org.apache.tools.ant.types;

import java.util.stream.Stream;

/* JADX INFO: loaded from: classes2.dex */
public interface ResourceCollection extends Iterable<Resource> {
    boolean isFilesystemOnly();

    int size();

    default Stream<? extends Resource> stream() {
        Stream.Builder builder = Stream.builder();
        forEach(builder);
        return builder.build();
    }

    default boolean isEmpty() {
        return size() == 0;
    }
}
