package org.apache.tools.ant.types.resources;

import java.io.File;
import java.util.Collection;
import java.util.Iterator;
import java.util.Objects;
import java.util.Stack;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.taskdefs.Expand;
import org.apache.tools.ant.types.DataType;
import org.apache.tools.ant.types.Mapper;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.util.FileNameMapper;
import org.apache.tools.ant.util.IdentityMapper;
import org.apache.tools.ant.util.MergingMapper;

/* JADX INFO: loaded from: classes2.dex */
public class MappedResourceCollection extends DataType implements ResourceCollection, Cloneable {
    private ResourceCollection nested = null;
    private Mapper mapper = null;
    private boolean enableMultipleMappings = false;
    private boolean cache = false;
    private Collection<Resource> cachedColl = null;

    public synchronized void add(ResourceCollection resourceCollection) throws BuildException {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        if (this.nested != null) {
            throw new BuildException("Only one resource collection can be nested into mappedresources", getLocation());
        }
        setChecked(false);
        this.cachedColl = null;
        this.nested = resourceCollection;
    }

    public Mapper createMapper() throws BuildException {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        if (this.mapper != null) {
            throw new BuildException(Expand.ERROR_MULTIPLE_MAPPERS, getLocation());
        }
        setChecked(false);
        Mapper mapper = new Mapper(getProject());
        this.mapper = mapper;
        this.cachedColl = null;
        return mapper;
    }

    public void add(FileNameMapper fileNameMapper) {
        createMapper().add(fileNameMapper);
    }

    public void setEnableMultipleMappings(boolean z) {
        this.enableMultipleMappings = z;
    }

    public void setCache(boolean z) {
        this.cache = z;
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public boolean isFilesystemOnly() {
        if (isReference()) {
            return getRef().isFilesystemOnly();
        }
        checkInitialized();
        return false;
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public int size() {
        if (isReference()) {
            return getRef().size();
        }
        checkInitialized();
        return cacheCollection().size();
    }

    @Override // java.lang.Iterable
    public Iterator<Resource> iterator() {
        if (isReference()) {
            return getRef().iterator();
        }
        checkInitialized();
        return cacheCollection().iterator();
    }

    @Override // org.apache.tools.ant.types.DataType
    public void setRefid(Reference reference) {
        if (this.nested != null || this.mapper != null) {
            throw tooManyAttributes();
        }
        super.setRefid(reference);
    }

    @Override // org.apache.tools.ant.types.DataType, org.apache.tools.ant.ProjectComponent
    public Object clone() {
        try {
            MappedResourceCollection mappedResourceCollection = (MappedResourceCollection) super.clone();
            mappedResourceCollection.nested = this.nested;
            mappedResourceCollection.mapper = this.mapper;
            mappedResourceCollection.cachedColl = null;
            return mappedResourceCollection;
        } catch (CloneNotSupportedException e) {
            throw new BuildException(e);
        }
    }

    @Override // org.apache.tools.ant.types.DataType
    protected synchronized void dieOnCircularReference(Stack<Object> stack, Project project) throws BuildException {
        if (isChecked()) {
            return;
        }
        if (isReference()) {
            super.dieOnCircularReference(stack, project);
        } else {
            checkInitialized();
            Mapper mapper = this.mapper;
            if (mapper != null) {
                pushAndInvokeCircularReferenceCheck(mapper, stack, project);
            }
            Object obj = this.nested;
            if (obj instanceof DataType) {
                pushAndInvokeCircularReferenceCheck((DataType) obj, stack, project);
            }
            setChecked(true);
        }
    }

    private void checkInitialized() {
        if (this.nested == null) {
            throw new BuildException("A nested resource collection element is required", getLocation());
        }
        dieOnCircularReference();
    }

    private synchronized Collection<Resource> cacheCollection() {
        if (this.cachedColl == null || !this.cache) {
            this.cachedColl = getCollection();
        }
        return this.cachedColl;
    }

    private Collection<Resource> getCollection() {
        Stream map;
        Mapper mapper = this.mapper;
        final FileNameMapper identityMapper = mapper == null ? new IdentityMapper() : mapper.getImplementation();
        if (this.enableMultipleMappings) {
            map = this.nested.stream().flatMap(new Function() { // from class: org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda3
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    Resource resource = (Resource) obj;
                    return Stream.of((Object[]) identityMapper.mapFileName(resource.getName())).filter(new Predicate() { // from class: org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda0
                        @Override // java.util.function.Predicate
                        public final boolean test(Object obj2) {
                            return Objects.nonNull((String) obj2);
                        }
                    }).map(new Function() { // from class: org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda1
                        @Override // java.util.function.Function
                        public final Object apply(Object obj2) {
                            return new MergingMapper((String) obj2);
                        }
                    }).map(new Function() { // from class: org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda2
                        @Override // java.util.function.Function
                        public final Object apply(Object obj2) {
                            return MappedResourceCollection.lambda$getCollection$0(resource, (MergingMapper) obj2);
                        }
                    });
                }
            });
        } else {
            map = this.nested.stream().map(new Function() { // from class: org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda4
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return MappedResourceCollection.lambda$getCollection$2(identityMapper, (Resource) obj);
                }
            });
        }
        return (Collection) map.collect(Collectors.toList());
    }

    static /* synthetic */ MappedResource lambda$getCollection$0(Resource resource, MergingMapper mergingMapper) {
        return new MappedResource(resource, mergingMapper);
    }

    static /* synthetic */ MappedResource lambda$getCollection$2(FileNameMapper fileNameMapper, Resource resource) {
        return new MappedResource(resource, fileNameMapper);
    }

    @Override // org.apache.tools.ant.types.DataType
    public String toString() {
        if (isReference()) {
            return getRef().toString();
        }
        return isEmpty() ? "" : (String) stream().map(new AbstractResourceCollectionWrapper$$ExternalSyntheticLambda0()).collect(Collectors.joining(File.pathSeparator));
    }

    private MappedResourceCollection getRef() {
        return (MappedResourceCollection) getCheckedRef(MappedResourceCollection.class);
    }
}
