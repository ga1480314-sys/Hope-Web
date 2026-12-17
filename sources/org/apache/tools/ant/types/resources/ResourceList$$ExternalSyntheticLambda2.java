package org.apache.tools.ant.types.resources;

import java.util.function.Function;
import org.apache.tools.ant.types.ResourceCollection;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class ResourceList$$ExternalSyntheticLambda2 implements Function {
    @Override // java.util.function.Function
    public final Object apply(Object obj) {
        return ((ResourceCollection) obj).stream();
    }
}
