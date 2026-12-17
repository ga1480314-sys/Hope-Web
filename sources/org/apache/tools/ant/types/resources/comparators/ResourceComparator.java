package org.apache.tools.ant.types.resources.comparators;

import java.util.Comparator;
import org.apache.tools.ant.types.DataType;
import org.apache.tools.ant.types.Resource;

/* JADX INFO: loaded from: classes2.dex */
public abstract class ResourceComparator extends DataType implements Comparator<Resource> {
    protected abstract int resourceCompare(Resource resource, Resource resource2);

    @Override // java.util.Comparator
    public final int compare(Resource resource, Resource resource2) {
        dieOnCircularReference();
        return (isReference() ? getRef() : this).resourceCompare(resource, resource2);
    }

    public boolean equals(Object obj) {
        if (isReference()) {
            return getRef().equals(obj);
        }
        return obj != null && (obj == this || obj.getClass().equals(getClass()));
    }

    public synchronized int hashCode() {
        if (isReference()) {
            return getRef().hashCode();
        }
        return getClass().hashCode();
    }

    private ResourceComparator getRef() {
        return (ResourceComparator) getCheckedRef(ResourceComparator.class);
    }
}
