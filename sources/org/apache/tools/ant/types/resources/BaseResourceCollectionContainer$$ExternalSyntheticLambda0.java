package org.apache.tools.ant.types.resources;

import java.util.function.Predicate;
import org.apache.tools.ant.types.ResourceCollection;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class BaseResourceCollectionContainer$$ExternalSyntheticLambda0 implements Predicate {
    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        return ((ResourceCollection) obj).isFilesystemOnly();
    }
}
