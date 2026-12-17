package org.apache.tools.ant.types.resources;

import java.io.File;
import java.util.AbstractCollection;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.Objects;
import java.util.Optional;
import java.util.Spliterators;
import java.util.Stack;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import java.util.stream.StreamSupport;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.DataType;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;

/* JADX INFO: loaded from: classes2.dex */
public class Resources extends DataType implements AppendableResourceCollection {
    private List<ResourceCollection> rc;
    public static final ResourceCollection NONE = new ResourceCollection() { // from class: org.apache.tools.ant.types.resources.Resources.1
        @Override // org.apache.tools.ant.types.ResourceCollection
        public boolean isFilesystemOnly() {
            return true;
        }

        @Override // org.apache.tools.ant.types.ResourceCollection
        public int size() {
            return 0;
        }

        @Override // java.lang.Iterable
        public Iterator<Resource> iterator() {
            return Resources.EMPTY_ITERATOR;
        }
    };
    public static final Iterator<Resource> EMPTY_ITERATOR = Collections.emptyIterator();
    private Optional<Collection<Resource>> cacheColl = Optional.empty();
    private volatile boolean cache = false;

    private class MyCollection extends AbstractCollection<Resource> {
        private volatile Collection<Resource> cached;

        private MyCollection() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public int size() {
            return getCache().size();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
        public Iterator<Resource> iterator() {
            return getCache().iterator();
        }

        private synchronized Collection<Resource> getCache() {
            if (this.cached == null) {
                this.cached = (Collection) Resources.this.internalResources().collect(Collectors.toList());
            }
            return this.cached;
        }
    }

    private class MyIterator implements Iterator<Resource> {
        private Iterator<ResourceCollection> rci;
        private Iterator<Resource> ri;

        private MyIterator() {
            this.rci = Resources.this.getNested().iterator();
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            Iterator<Resource> it = this.ri;
            boolean zHasNext = it != null && it.hasNext();
            while (!zHasNext && this.rci.hasNext()) {
                Iterator<Resource> it2 = this.rci.next().iterator();
                this.ri = it2;
                zHasNext = it2.hasNext();
            }
            return zHasNext;
        }

        @Override // java.util.Iterator
        public Resource next() {
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            return this.ri.next();
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }
    }

    public Resources() {
    }

    public Resources(Project project) {
        setProject(project);
    }

    public void setCache(boolean z) {
        this.cache = z;
    }

    @Override // org.apache.tools.ant.types.resources.AppendableResourceCollection
    public synchronized void add(ResourceCollection resourceCollection) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        if (resourceCollection == null) {
            return;
        }
        if (this.rc == null) {
            this.rc = Collections.synchronizedList(new ArrayList());
        }
        this.rc.add(resourceCollection);
        invalidateExistingIterators();
        this.cacheColl = Optional.empty();
        setChecked(false);
    }

    @Override // java.lang.Iterable
    public synchronized Iterator<Resource> iterator() {
        if (isReference()) {
            return getRef().iterator();
        }
        validate();
        return new FailFast(this, (Iterator) this.cacheColl.map(new Function() { // from class: org.apache.tools.ant.types.resources.Resources$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Collection) obj).iterator();
            }
        }).orElseGet(new Supplier() { // from class: org.apache.tools.ant.types.resources.Resources$$ExternalSyntheticLambda2
            @Override // java.util.function.Supplier
            public final Object get() {
                return this.f$0.m2143lambda$iterator$0$orgapachetoolsanttypesresourcesResources();
            }
        }));
    }

    /* JADX INFO: renamed from: lambda$iterator$0$org-apache-tools-ant-types-resources-Resources, reason: not valid java name */
    /* synthetic */ Iterator m2143lambda$iterator$0$orgapachetoolsanttypesresourcesResources() {
        return new MyIterator();
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public synchronized int size() {
        if (isReference()) {
            return getRef().size();
        }
        validate();
        return this.cacheColl.isPresent() ? this.cacheColl.get().size() : (int) internalResources().count();
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public boolean isFilesystemOnly() {
        if (isReference()) {
            return getRef().isFilesystemOnly();
        }
        validate();
        return getNested().stream().allMatch(new BaseResourceCollectionContainer$$ExternalSyntheticLambda0());
    }

    @Override // org.apache.tools.ant.types.DataType
    public synchronized String toString() {
        if (isReference()) {
            return getRef().toString();
        }
        validate();
        return (String) (this.cache ? this.cacheColl.get().stream() : getNested().stream()).map(new Function() { // from class: org.apache.tools.ant.types.resources.Resources$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return String.valueOf(obj);
            }
        }).collect(Collectors.joining(File.pathSeparator));
    }

    @Override // org.apache.tools.ant.types.DataType
    protected void dieOnCircularReference(final Stack<Object> stack, final Project project) throws BuildException {
        if (isReference()) {
            super.dieOnCircularReference(stack, project);
            return;
        }
        if (isChecked()) {
            return;
        }
        Stream<ResourceCollection> stream = getNested().stream();
        final Class<DataType> cls = DataType.class;
        Objects.requireNonNull(DataType.class);
        Stream<ResourceCollection> streamFilter = stream.filter(new Predicate() { // from class: org.apache.tools.ant.types.resources.Resources$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return cls.isInstance((ResourceCollection) obj);
            }
        });
        final Class<DataType> cls2 = DataType.class;
        Objects.requireNonNull(DataType.class);
        streamFilter.map(new Function() { // from class: org.apache.tools.ant.types.resources.Resources$$ExternalSyntheticLambda4
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return (DataType) cls2.cast((ResourceCollection) obj);
            }
        }).forEach(new Consumer() { // from class: org.apache.tools.ant.types.resources.Resources$$ExternalSyntheticLambda5
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Resources.pushAndInvokeCircularReferenceCheck((DataType) obj, stack, project);
            }
        });
        setChecked(true);
    }

    protected void invalidateExistingIterators() {
        FailFast.invalidate(this);
    }

    private ResourceCollection getRef() {
        return (ResourceCollection) getCheckedRef(ResourceCollection.class);
    }

    private synchronized void validate() {
        dieOnCircularReference();
        if (this.cache && !this.cacheColl.isPresent()) {
            this.cacheColl = Optional.of(new MyCollection());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized List<ResourceCollection> getNested() {
        List<ResourceCollection> listEmptyList;
        listEmptyList = this.rc;
        if (listEmptyList == null) {
            listEmptyList = Collections.emptyList();
        }
        return listEmptyList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized Stream<Resource> internalResources() {
        return StreamSupport.stream(Spliterators.spliteratorUnknownSize(new MyIterator(), 256), false);
    }
}
