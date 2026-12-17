package org.apache.tools.ant.types.resources;

import java.util.Iterator;
import java.util.LinkedList;
import java.util.Objects;
import java.util.Stack;
import java.util.function.Function;
import java.util.function.ToIntFunction;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.ArchiveFileSet;
import org.apache.tools.ant.types.DataType;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.TarFileSet;
import org.apache.tools.ant.types.ZipFileSet;

/* JADX INFO: loaded from: classes2.dex */
public class Archives extends DataType implements ResourceCollection, Cloneable {
    private Union zips = new Union();
    private Union tars = new Union();

    public Union createZips() {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        setChecked(false);
        return this.zips;
    }

    public Union createTars() {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        setChecked(false);
        return this.tars;
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public int size() {
        if (isReference()) {
            return getRef().size();
        }
        dieOnCircularReference();
        return streamArchives().mapToInt(new ToIntFunction() { // from class: org.apache.tools.ant.types.resources.Archives$$ExternalSyntheticLambda2
            @Override // java.util.function.ToIntFunction
            public final int applyAsInt(Object obj) {
                return ((ArchiveFileSet) obj).size();
            }
        }).sum();
    }

    @Override // java.lang.Iterable
    public Iterator<Resource> iterator() {
        if (isReference()) {
            return getRef().iterator();
        }
        dieOnCircularReference();
        Stream<R> streamFlatMap = streamArchives().flatMap(new Function() { // from class: org.apache.tools.ant.types.resources.Archives$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((ArchiveFileSet) obj).stream();
            }
        });
        final Class<Resource> cls = Resource.class;
        Objects.requireNonNull(Resource.class);
        return streamFlatMap.map(new Function() { // from class: org.apache.tools.ant.types.resources.Archives$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return (Resource) cls.cast((Resource) obj);
            }
        }).iterator();
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public boolean isFilesystemOnly() {
        if (isReference()) {
            return getRef().isFilesystemOnly();
        }
        dieOnCircularReference();
        return false;
    }

    @Override // org.apache.tools.ant.types.DataType
    public void setRefid(Reference reference) {
        if (!this.zips.getResourceCollections().isEmpty() || !this.tars.getResourceCollections().isEmpty()) {
            throw tooManyAttributes();
        }
        super.setRefid(reference);
    }

    @Override // org.apache.tools.ant.types.DataType, org.apache.tools.ant.ProjectComponent
    public Object clone() {
        try {
            Archives archives = (Archives) super.clone();
            archives.zips = (Union) this.zips.clone();
            archives.tars = (Union) this.tars.clone();
            return archives;
        } catch (CloneNotSupportedException e) {
            throw new BuildException(e);
        }
    }

    protected Iterator<ArchiveFileSet> grabArchives() {
        return streamArchives().iterator();
    }

    private Stream<ArchiveFileSet> streamArchives() {
        LinkedList linkedList = new LinkedList();
        Iterator<Resource> it = this.zips.iterator();
        while (it.hasNext()) {
            linkedList.add(configureArchive(new ZipFileSet(), it.next()));
        }
        Iterator<Resource> it2 = this.tars.iterator();
        while (it2.hasNext()) {
            linkedList.add(configureArchive(new TarFileSet(), it2.next()));
        }
        return linkedList.stream();
    }

    protected ArchiveFileSet configureArchive(ArchiveFileSet archiveFileSet, Resource resource) {
        archiveFileSet.setProject(getProject());
        archiveFileSet.setSrcResource(resource);
        return archiveFileSet;
    }

    @Override // org.apache.tools.ant.types.DataType
    protected synchronized void dieOnCircularReference(Stack<Object> stack, Project project) throws BuildException {
        if (isChecked()) {
            return;
        }
        if (isReference()) {
            super.dieOnCircularReference(stack, project);
        } else {
            pushAndInvokeCircularReferenceCheck(this.zips, stack, project);
            pushAndInvokeCircularReferenceCheck(this.tars, stack, project);
            setChecked(true);
        }
    }

    private Archives getRef() {
        return (Archives) getCheckedRef(Archives.class);
    }
}
