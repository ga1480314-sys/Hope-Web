package org.apache.tools.ant.types.resources;

import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;

/* JADX INFO: loaded from: classes2.dex */
public class Union extends BaseResourceCollectionContainer {
    public static /* synthetic */ LinkedHashSet $r8$lambda$GMX4HiFPZkfx8KWQZMqhiH4Cz8w() {
        return new LinkedHashSet();
    }

    public static Union getInstance(ResourceCollection resourceCollection) {
        return resourceCollection instanceof Union ? (Union) resourceCollection : new Union(resourceCollection);
    }

    public Union() {
    }

    public Union(Project project) {
        super(project);
    }

    public Union(ResourceCollection resourceCollection) {
        this(Project.getProject(resourceCollection), resourceCollection);
    }

    public Union(Project project, ResourceCollection resourceCollection) {
        super(project);
        add(resourceCollection);
    }

    public String[] list() {
        if (isReference()) {
            return getRef().list();
        }
        return (String[]) streamResources().map(new AbstractResourceCollectionWrapper$$ExternalSyntheticLambda0()).toArray(new IntFunction() { // from class: org.apache.tools.ant.types.resources.Union$$ExternalSyntheticLambda2
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return Union.lambda$list$0(i);
            }
        });
    }

    static /* synthetic */ String[] lambda$list$0(int i) {
        return new String[i];
    }

    public Resource[] listResources() {
        if (isReference()) {
            return getRef().listResources();
        }
        return (Resource[]) streamResources().toArray(new IntFunction() { // from class: org.apache.tools.ant.types.resources.Union$$ExternalSyntheticLambda0
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return Union.lambda$listResources$1(i);
            }
        });
    }

    static /* synthetic */ Resource[] lambda$listResources$1(int i) {
        return new Resource[i];
    }

    @Override // org.apache.tools.ant.types.resources.BaseResourceCollectionContainer
    protected Collection<Resource> getCollection() {
        return getAllResources();
    }

    @Deprecated
    protected <T> Collection<T> getCollection(boolean z) {
        if (z) {
            return (Collection<T>) getAllToStrings();
        }
        return getAllResources();
    }

    protected Collection<String> getAllToStrings() {
        return (Collection) streamResources(new AbstractResourceCollectionWrapper$$ExternalSyntheticLambda0()).collect(Collectors.toCollection(new Union$$ExternalSyntheticLambda1()));
    }

    protected Set<Resource> getAllResources() {
        return (Set) streamResources().collect(Collectors.toCollection(new Union$$ExternalSyntheticLambda1()));
    }

    private Union getRef() {
        return (Union) getCheckedRef(Union.class);
    }

    private Stream<? extends Resource> streamResources() {
        return streamResources(Function.identity());
    }

    private <T> Stream<? extends T> streamResources(Function<? super Resource, ? extends T> function) {
        return getResourceCollections().stream().flatMap(new ResourceList$$ExternalSyntheticLambda2()).map(function).distinct();
    }
}
