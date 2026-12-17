package org.apache.tools.ant.types.resources;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.function.Supplier;
import org.apache.tools.ant.types.Resource;

/* JADX INFO: loaded from: classes2.dex */
public class LazyResourceCollectionWrapper extends AbstractResourceCollectionWrapper {
    private Iterator<Resource> filteringIterator;
    private final List<Resource> cachedResources = new ArrayList();
    private final Supplier<Iterator<Resource>> filteringIteratorSupplier = new Supplier() { // from class: org.apache.tools.ant.types.resources.LazyResourceCollectionWrapper$$ExternalSyntheticLambda0
        @Override // java.util.function.Supplier
        public final Object get() {
            return this.f$0.m2140lambda$new$0$orgapachetoolsanttypesresourcesLazyResourceCollectionWrapper();
        }
    };

    protected boolean filterResource(Resource resource) {
        return false;
    }

    /* JADX INFO: renamed from: lambda$new$0$org-apache-tools-ant-types-resources-LazyResourceCollectionWrapper, reason: not valid java name */
    /* synthetic */ Iterator m2140lambda$new$0$orgapachetoolsanttypesresourcesLazyResourceCollectionWrapper() {
        return new FilteringIterator(getResourceCollection().iterator());
    }

    @Override // org.apache.tools.ant.types.resources.AbstractResourceCollectionWrapper
    protected Iterator<Resource> createIterator() {
        if (isCache()) {
            if (this.filteringIterator == null) {
                this.filteringIterator = this.filteringIteratorSupplier.get();
            }
            return new CachedIterator(this.filteringIterator);
        }
        return this.filteringIteratorSupplier.get();
    }

    @Override // org.apache.tools.ant.types.resources.AbstractResourceCollectionWrapper
    protected int getSize() {
        Iterator<Resource> itCreateIterator = createIterator();
        int i = 0;
        while (itCreateIterator.hasNext()) {
            itCreateIterator.next();
            i++;
        }
        return i;
    }

    private class FilteringIterator implements Iterator<Resource> {
        protected final Iterator<Resource> it;
        Resource next = null;
        boolean ended = false;

        FilteringIterator(Iterator<Resource> it) {
            this.it = it;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (this.ended) {
                return false;
            }
            while (this.next == null) {
                if (!this.it.hasNext()) {
                    this.ended = true;
                    return false;
                }
                Resource next = this.it.next();
                this.next = next;
                if (LazyResourceCollectionWrapper.this.filterResource(next)) {
                    this.next = null;
                }
            }
            return true;
        }

        @Override // java.util.Iterator
        public Resource next() {
            if (!hasNext()) {
                throw new UnsupportedOperationException();
            }
            Resource resource = this.next;
            this.next = null;
            return resource;
        }
    }

    private class CachedIterator implements Iterator<Resource> {
        int cursor = 0;
        private final Iterator<Resource> it;

        public CachedIterator(Iterator<Resource> it) {
            this.it = it;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            synchronized (LazyResourceCollectionWrapper.this.cachedResources) {
                if (LazyResourceCollectionWrapper.this.cachedResources.size() > this.cursor) {
                    return true;
                }
                if (!this.it.hasNext()) {
                    return false;
                }
                LazyResourceCollectionWrapper.this.cachedResources.add(this.it.next());
                return true;
            }
        }

        @Override // java.util.Iterator
        public Resource next() {
            Resource resource;
            if (hasNext()) {
                synchronized (LazyResourceCollectionWrapper.this.cachedResources) {
                    List list = LazyResourceCollectionWrapper.this.cachedResources;
                    int i = this.cursor;
                    this.cursor = i + 1;
                    resource = (Resource) list.get(i);
                }
                return resource;
            }
            throw new NoSuchElementException();
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }
    }
}
