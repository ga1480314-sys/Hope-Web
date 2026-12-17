package org.apache.tools.ant.types.resources.selectors;

import java.util.function.Predicate;
import org.apache.tools.ant.types.Resource;

/* JADX INFO: loaded from: classes2.dex */
public class None extends ResourceSelectorContainer implements ResourceSelector {
    public None() {
    }

    public None(ResourceSelector... resourceSelectorArr) {
        super(resourceSelectorArr);
    }

    @Override // org.apache.tools.ant.types.resources.selectors.ResourceSelector
    public boolean isSelected(final Resource resource) {
        return getResourceSelectors().stream().noneMatch(new Predicate() { // from class: org.apache.tools.ant.types.resources.selectors.None$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((ResourceSelector) obj).isSelected(resource);
            }
        });
    }
}
