package org.apache.tools.ant.types.resources;

import java.util.Collection;
import java.util.Objects;
import java.util.Stack;
import java.util.function.Function;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.DataType;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.resources.comparators.DelegatedResourceComparator;
import org.apache.tools.ant.types.resources.comparators.ResourceComparator;

/* JADX INFO: loaded from: classes2.dex */
public class Sort extends BaseResourceCollectionWrapper {
    private DelegatedResourceComparator comp = new DelegatedResourceComparator();

    @Override // org.apache.tools.ant.types.resources.BaseResourceCollectionWrapper
    protected synchronized Collection<Resource> getCollection() {
        Stream<? extends Resource> stream;
        final Class<Resource> cls;
        stream = getResourceCollection().stream();
        cls = Resource.class;
        Objects.requireNonNull(Resource.class);
        return (Collection) stream.map(new Function() { // from class: org.apache.tools.ant.types.resources.Sort$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return (Resource) cls.cast((Resource) obj);
            }
        }).sorted(this.comp).collect(Collectors.toList());
    }

    public synchronized void add(ResourceComparator resourceComparator) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        this.comp.add(resourceComparator);
        FailFast.invalidate(this);
        setChecked(false);
    }

    @Override // org.apache.tools.ant.types.resources.AbstractResourceCollectionWrapper, org.apache.tools.ant.types.DataType
    protected synchronized void dieOnCircularReference(Stack<Object> stack, Project project) throws BuildException {
        if (isChecked()) {
            return;
        }
        super.dieOnCircularReference(stack, project);
        if (!isReference()) {
            DataType.pushAndInvokeCircularReferenceCheck(this.comp, stack, project);
            setChecked(true);
        }
    }
}
