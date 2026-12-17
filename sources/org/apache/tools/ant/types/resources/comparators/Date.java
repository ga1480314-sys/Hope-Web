package org.apache.tools.ant.types.resources.comparators;

import java.util.Comparator;
import java.util.function.ToLongFunction;
import org.apache.tools.ant.types.Resource;

/* JADX INFO: loaded from: classes2.dex */
public class Date extends ResourceComparator {
    @Override // org.apache.tools.ant.types.resources.comparators.ResourceComparator
    protected int resourceCompare(Resource resource, Resource resource2) {
        return Comparator.comparingLong(new ToLongFunction() { // from class: org.apache.tools.ant.types.resources.comparators.Date$$ExternalSyntheticLambda0
            @Override // java.util.function.ToLongFunction
            public final long applyAsLong(Object obj) {
                return ((Resource) obj).getLastModified();
            }
        }).compare(resource, resource2);
    }
}
