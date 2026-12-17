package org.apache.tools.ant.types.resources;

import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.ResourceCollection;

/* JADX INFO: loaded from: classes2.dex */
public interface AppendableResourceCollection extends ResourceCollection {
    void add(ResourceCollection resourceCollection) throws BuildException;
}
