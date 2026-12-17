package org.apache.tools.ant.types.resources.selectors;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Stack;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.DataType;

/* JADX INFO: loaded from: classes2.dex */
public class ResourceSelectorContainer extends DataType {
    private final List<ResourceSelector> resourceSelectors = new ArrayList();

    public ResourceSelectorContainer() {
    }

    public ResourceSelectorContainer(ResourceSelector... resourceSelectorArr) {
        for (ResourceSelector resourceSelector : resourceSelectorArr) {
            add(resourceSelector);
        }
    }

    public void add(ResourceSelector resourceSelector) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        if (resourceSelector == null) {
            return;
        }
        this.resourceSelectors.add(resourceSelector);
        setChecked(false);
    }

    public boolean hasSelectors() {
        if (isReference()) {
            return getRef().hasSelectors();
        }
        dieOnCircularReference();
        return !this.resourceSelectors.isEmpty();
    }

    public int selectorCount() {
        if (isReference()) {
            return getRef().selectorCount();
        }
        dieOnCircularReference();
        return this.resourceSelectors.size();
    }

    public Iterator<ResourceSelector> getSelectors() {
        if (isReference()) {
            return getRef().getSelectors();
        }
        return getResourceSelectors().iterator();
    }

    public List<ResourceSelector> getResourceSelectors() {
        if (isReference()) {
            return getRef().getResourceSelectors();
        }
        dieOnCircularReference();
        return Collections.unmodifiableList(this.resourceSelectors);
    }

    @Override // org.apache.tools.ant.types.DataType
    protected void dieOnCircularReference(Stack<Object> stack, Project project) throws BuildException {
        if (isChecked()) {
            return;
        }
        if (isReference()) {
            super.dieOnCircularReference(stack, project);
            return;
        }
        for (Object obj : this.resourceSelectors) {
            if (obj instanceof DataType) {
                pushAndInvokeCircularReferenceCheck((DataType) obj, stack, project);
            }
        }
        setChecked(true);
    }

    private ResourceSelectorContainer getRef() {
        return (ResourceSelectorContainer) getCheckedRef(ResourceSelectorContainer.class);
    }
}
