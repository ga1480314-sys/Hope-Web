package org.apache.tools.ant.types.resources;

import java.util.Iterator;
import java.util.Stack;
import java.util.function.Predicate;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.resources.selectors.ResourceSelector;
import org.apache.tools.ant.types.resources.selectors.ResourceSelectorContainer;

/* JADX INFO: loaded from: classes2.dex */
public class Restrict extends ResourceSelectorContainer implements ResourceCollection {
    private LazyResourceCollectionWrapper w = new AnonymousClass1();

    /* JADX INFO: renamed from: org.apache.tools.ant.types.resources.Restrict$1, reason: invalid class name */
    class AnonymousClass1 extends LazyResourceCollectionWrapper {
        AnonymousClass1() {
        }

        static /* synthetic */ boolean lambda$filterResource$0(Resource resource, ResourceSelector resourceSelector) {
            return !resourceSelector.isSelected(resource);
        }

        @Override // org.apache.tools.ant.types.resources.LazyResourceCollectionWrapper
        protected boolean filterResource(final Resource resource) {
            return Restrict.this.getResourceSelectors().stream().anyMatch(new Predicate() { // from class: org.apache.tools.ant.types.resources.Restrict$1$$ExternalSyntheticLambda0
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return Restrict.AnonymousClass1.lambda$filterResource$0(resource, (ResourceSelector) obj);
                }
            });
        }
    }

    public synchronized void add(ResourceCollection resourceCollection) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        if (resourceCollection == null) {
            return;
        }
        this.w.add(resourceCollection);
        setChecked(false);
    }

    public synchronized void setCache(boolean z) {
        this.w.setCache(z);
    }

    public synchronized boolean isCache() {
        return this.w.isCache();
    }

    @Override // org.apache.tools.ant.types.resources.selectors.ResourceSelectorContainer
    public synchronized void add(ResourceSelector resourceSelector) {
        if (resourceSelector == null) {
            return;
        }
        super.add(resourceSelector);
        FailFast.invalidate(this);
    }

    @Override // java.lang.Iterable
    public final synchronized Iterator<Resource> iterator() {
        if (isReference()) {
            return getRef().iterator();
        }
        dieOnCircularReference();
        return this.w.iterator();
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public synchronized int size() {
        if (isReference()) {
            return getRef().size();
        }
        dieOnCircularReference();
        return this.w.size();
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public synchronized boolean isFilesystemOnly() {
        if (isReference()) {
            return getRef().isFilesystemOnly();
        }
        dieOnCircularReference();
        return this.w.isFilesystemOnly();
    }

    @Override // org.apache.tools.ant.types.DataType
    public synchronized String toString() {
        if (isReference()) {
            return getRef().toString();
        }
        dieOnCircularReference();
        return this.w.toString();
    }

    @Override // org.apache.tools.ant.types.resources.selectors.ResourceSelectorContainer, org.apache.tools.ant.types.DataType
    protected synchronized void dieOnCircularReference(Stack<Object> stack, Project project) {
        if (isChecked()) {
            return;
        }
        super.dieOnCircularReference(stack, project);
        if (!isReference()) {
            pushAndInvokeCircularReferenceCheck(this.w, stack, project);
            setChecked(true);
        }
    }

    private Restrict getRef() {
        return (Restrict) getCheckedRef(Restrict.class);
    }
}
