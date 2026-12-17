package org.apache.tools.ant.types.resources;

import java.util.Collection;
import java.util.List;
import java.util.stream.Collectors;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;

/* JADX INFO: loaded from: classes2.dex */
public class Last extends SizeLimitCollection {
    @Override // org.apache.tools.ant.types.resources.BaseResourceCollectionWrapper
    protected Collection<Resource> getCollection() {
        int validCount = getValidCount();
        ResourceCollection resourceCollection = getResourceCollection();
        int size = resourceCollection.size();
        int iMax = Math.max(0, size - validCount);
        List list = (List) resourceCollection.stream().skip(iMax).collect(Collectors.toList());
        int size2 = list.size();
        if (size2 == validCount || (size < validCount && size2 == size)) {
            return list;
        }
        String str = String.format("Resource collection %s reports size %d but returns %d elements.", resourceCollection, Integer.valueOf(size), Integer.valueOf(iMax + size2));
        if (size2 > validCount) {
            log(str, 1);
            return list.subList(size2 - validCount, size2);
        }
        throw new BuildException(str);
    }
}
