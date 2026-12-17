package org.apache.tools.ant.types.resources;

import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Objects;
import java.util.Stack;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.PropertyHelper;
import org.apache.tools.ant.filters.util.ChainReaderHelper;
import org.apache.tools.ant.types.DataType;
import org.apache.tools.ant.types.FilterChain;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;

/* JADX INFO: loaded from: classes2.dex */
public class ResourceList extends DataType implements ResourceCollection {
    private File baseDir;
    private final Vector<FilterChain> filterChains = new Vector<>();
    private final ArrayList<ResourceCollection> textDocuments = new ArrayList<>();
    private AppendableResourceCollection cachedResources = null;
    private String encoding = null;
    private boolean preserveDuplicates = false;

    public void add(ResourceCollection resourceCollection) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        this.textDocuments.add(resourceCollection);
        setChecked(false);
    }

    public final void addFilterChain(FilterChain filterChain) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        this.filterChains.add(filterChain);
        setChecked(false);
    }

    public final void setEncoding(String str) {
        if (isReference()) {
            throw tooManyAttributes();
        }
        this.encoding = str;
    }

    public final void setBasedir(File file) {
        if (isReference()) {
            throw tooManyAttributes();
        }
        this.baseDir = file;
    }

    public final void setPreserveDuplicates(boolean z) {
        if (isReference()) {
            throw tooManyAttributes();
        }
        this.preserveDuplicates = z;
    }

    @Override // org.apache.tools.ant.types.DataType
    public void setRefid(Reference reference) throws BuildException {
        if (this.encoding != null) {
            throw tooManyAttributes();
        }
        if (!this.filterChains.isEmpty() || !this.textDocuments.isEmpty()) {
            throw noChildrenAllowed();
        }
        super.setRefid(reference);
    }

    @Override // java.lang.Iterable
    public final synchronized Iterator<Resource> iterator() {
        if (isReference()) {
            return getRef().iterator();
        }
        return cache().iterator();
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public synchronized int size() {
        if (isReference()) {
            return getRef().size();
        }
        return cache().size();
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public synchronized boolean isFilesystemOnly() {
        if (isReference()) {
            return getRef().isFilesystemOnly();
        }
        return cache().isFilesystemOnly();
    }

    @Override // org.apache.tools.ant.types.DataType
    protected synchronized void dieOnCircularReference(Stack<Object> stack, Project project) throws BuildException {
        if (isChecked()) {
            return;
        }
        if (isReference()) {
            super.dieOnCircularReference(stack, project);
        } else {
            for (Object obj : this.textDocuments) {
                if (obj instanceof DataType) {
                    pushAndInvokeCircularReferenceCheck((DataType) obj, stack, project);
                }
            }
            Iterator<FilterChain> it = this.filterChains.iterator();
            while (it.hasNext()) {
                pushAndInvokeCircularReferenceCheck(it.next(), stack, project);
            }
            setChecked(true);
        }
    }

    private ResourceList getRef() {
        return (ResourceList) getCheckedRef(ResourceList.class);
    }

    private AppendableResourceCollection newResourceCollection() {
        if (this.preserveDuplicates) {
            Resources resources = new Resources();
            resources.setCache(true);
            return resources;
        }
        Union union = new Union();
        union.setCache(true);
        return union;
    }

    private synchronized ResourceCollection cache() {
        if (this.cachedResources == null) {
            dieOnCircularReference();
            this.cachedResources = newResourceCollection();
            Stream map = this.textDocuments.stream().flatMap(new ResourceList$$ExternalSyntheticLambda2()).map(new Function() { // from class: org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda3
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return this.f$0.read((Resource) obj);
                }
            });
            final AppendableResourceCollection appendableResourceCollection = this.cachedResources;
            Objects.requireNonNull(appendableResourceCollection);
            map.forEach(new Consumer() { // from class: org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda4
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    appendableResourceCollection.add((ResourceCollection) obj);
                }
            });
        }
        return this.cachedResources;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public ResourceCollection read(Resource resource) {
        try {
            BufferedReader bufferedReader = new BufferedReader(open(resource));
            try {
                final AppendableResourceCollection appendableResourceCollectionNewResourceCollection = newResourceCollection();
                Stream<R> map = bufferedReader.lines().map(new Function() { // from class: org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda0
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return this.f$0.parse((String) obj);
                    }
                });
                Objects.requireNonNull(appendableResourceCollectionNewResourceCollection);
                map.forEach(new Consumer() { // from class: org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda1
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        appendableResourceCollectionNewResourceCollection.add((Resource) obj);
                    }
                });
                bufferedReader.close();
                return appendableResourceCollectionNewResourceCollection;
            } catch (Throwable th) {
                try {
                    bufferedReader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException("Unable to read resource " + resource.getName() + ": " + e, e, getLocation());
        }
    }

    private Reader open(Resource resource) throws IOException {
        ChainReaderHelper chainReaderHelper = new ChainReaderHelper();
        BufferedInputStream bufferedInputStream = new BufferedInputStream(resource.getInputStream());
        String str = this.encoding;
        chainReaderHelper.setPrimaryReader(new InputStreamReader(bufferedInputStream, str == null ? Charset.defaultCharset() : Charset.forName(str)));
        chainReaderHelper.setFilterChains(this.filterChains);
        chainReaderHelper.setProject(getProject());
        return chainReaderHelper.getAssembledReader();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Resource parse(String str) {
        Object properties = PropertyHelper.getPropertyHelper(getProject()).parseProperties(str);
        if (properties instanceof Resource) {
            return (Resource) properties;
        }
        String string = properties.toString();
        if (string.contains(":")) {
            try {
                return new URLResource(string);
            } catch (BuildException unused) {
            }
        }
        if (this.baseDir != null) {
            FileResource fileResource = new FileResource(this.baseDir, string);
            fileResource.setProject(getProject());
            return fileResource;
        }
        return new FileResource(getProject(), string);
    }
}
